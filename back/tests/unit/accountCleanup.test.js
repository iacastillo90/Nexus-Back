jest.mock('axios');
const axios = require('axios');
const { config } = require('../../src/config');
const cleanup = require('../../src/services/accountCleanup.service');
const audio = require('../../src/modules/communications/audio.service');

describe('Limpieza externa al borrar una cuenta', () => {
    const userId = '11111111-1111-4111-8111-111111111111';
    const savedMedia = { ...config.media };
    const savedKey = config.ai.elevenlabsKey;
    let fetchMock;

    beforeEach(() => {
        Object.assign(config.media, { cloudName: 'demo', apiKey: 'k', apiSecret: 's' });
        config.ai.elevenlabsKey = 'el-key';
        fetchMock = jest.spyOn(global, 'fetch');
        jest.spyOn(audio, 'deletePostAudio').mockResolvedValue();
        axios.delete.mockReset();
    });

    afterEach(() => {
        Object.assign(config.media, savedMedia);
        config.ai.elevenlabsKey = savedKey;
        jest.restoreAllMocks();
    });

    const json = (body, ok = true) => ({ ok, json: async () => body });

    it('deletes media by folder, the cloned voice and cached audio', async () => {
        fetchMock
            .mockResolvedValueOnce(json({ deleted: { a: 'deleted', b: 'deleted' }, partial: true }))
            .mockResolvedValueOnce(json({ deleted: { c: 'deleted' }, partial: false }))
            .mockResolvedValueOnce(json({ deleted: { v: 'deleted' }, partial: false }));
        axios.delete.mockResolvedValue({ status: 200 });

        const report = await cleanup.run({ userId, voiceId: 'voz-1', postIds: ['p1', 'p2'] });

        expect(report).toEqual({ media: 'ok', voice: 'ok', audio: 'ok' });
        const urls = fetchMock.mock.calls.map(([url]) => url);
        expect(urls[0]).toContain('/demo/resources/image/upload?prefix=' + encodeURIComponent(`nexus/${userId}/`));
        expect(urls[2]).toContain('/resources/video/upload');
        expect(fetchMock.mock.calls[0][1]).toMatchObject({ method: 'DELETE' });
        expect(fetchMock.mock.calls[0][1].headers.Authorization).toBe(`Basic ${Buffer.from('k:s').toString('base64')}`);
        expect(axios.delete).toHaveBeenCalledWith(
            'https://api.elevenlabs.io/v1/voices/voz-1',
            expect.objectContaining({ headers: { 'xi-api-key': 'el-key' } }),
        );
        expect(audio.deletePostAudio).toHaveBeenCalledTimes(2);
    });

    it('reports failures without throwing', async () => {
        fetchMock.mockResolvedValue(json({}, false));
        axios.delete.mockRejectedValue(Object.assign(new Error('boom'), { response: { status: 500 } }));
        const report = await cleanup.run({ userId, voiceId: 'voz-1', postIds: [] });
        expect(report).toEqual({ media: 'failed', voice: 'failed', audio: 'ok' });
    });

    it('skips what is not configured or does not exist', async () => {
        Object.assign(config.media, { cloudName: '' });
        axios.delete.mockRejectedValue(Object.assign(new Error('nf'), { response: { status: 404 } }));
        const report = await cleanup.run({ userId, voiceId: 'gone', postIds: [] });
        expect(report).toEqual({ media: 'ok', voice: 'ok', audio: 'ok' });
        expect(fetchMock).not.toHaveBeenCalled();
    });
});
