import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/datasources/voice_datasource.dart';

/// Graba una muestra, crea la voz del usuario y la prueba leyendo un texto.
class VoiceCloningScreen extends ConsumerStatefulWidget {
  const VoiceCloningScreen({super.key});

  @override
  ConsumerState<VoiceCloningScreen> createState() => _VoiceCloningScreenState();
}

class _VoiceCloningScreenState extends ConsumerState<VoiceCloningScreen> {
  static const _script =
      'Hola, esta es mi voz en Nexus. Leo este texto con calma y a mi ritmo '
      'normal, para que la copia suene como yo. Me gusta compartir ideas, '
      'aprender de otras personas y crear cosas nuevas cada día.';
  static const _minSeconds = 10;
  static const _maxSeconds = 120;

  final _recorder = AudioRecorder();
  final _player = AudioPlayer();
  final _testController =
      TextEditingController(text: 'Hola, así suena mi voz en Nexus.');
  StreamSubscription<void>? _playerDone;

  bool _recording = false;
  bool _playingSample = false;
  bool _uploading = false;
  bool _speaking = false;
  bool _consent = false;
  bool _deleting = false;
  String? _samplePath;
  int _seconds = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _playerDone = _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _playingSample = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _playerDone?.cancel();
    _recorder.dispose();
    _player.dispose();
    _testController.dispose();
    _deleteFile(_samplePath);
    super.dispose();
  }

  void _deleteFile(String? path) {
    if (path == null) return;
    final file = File(path);
    if (file.existsSync()) file.deleteSync();
  }

  Future<void> _startRecording() async {
    try {
      if (!await _recorder.hasPermission()) {
        if (mounted) {
          showMessage(
            context,
            'Nexus necesita el micrófono. Actívalo en los ajustes de la app.',
            isError: true,
          );
        }
        return;
      }
      final dir = await getTemporaryDirectory();
      final path =
          '${dir.path}/voz_${DateTime.now().millisecondsSinceEpoch}.m4a';
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: path,
      );
      _deleteFile(_samplePath);
      setState(() {
        _recording = true;
        _samplePath = null;
        _seconds = 0;
      });
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _seconds++);
        if (_seconds >= _maxSeconds) _stopRecording();
      });
    } catch (_) {
      if (mounted) {
        showMessage(context, 'No se pudo empezar a grabar.', isError: true);
      }
    }
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    final path = await _recorder.stop();
    if (!mounted) return;
    setState(() {
      _recording = false;
      _samplePath = path;
    });
    if (_seconds < _minSeconds) {
      showMessage(
        context,
        'Graba al menos $_minSeconds segundos para que la voz se parezca a la tuya.',
        isError: true,
      );
    }
  }

  Future<void> _togglePlaySample() async {
    final path = _samplePath;
    if (path == null) return;
    if (_playingSample) {
      await _player.stop();
      setState(() => _playingSample = false);
    } else {
      await _player.play(DeviceFileSource(path));
      setState(() => _playingSample = true);
    }
  }

  void _discardSample() {
    _player.stop();
    _deleteFile(_samplePath);
    setState(() {
      _samplePath = null;
      _playingSample = false;
      _seconds = 0;
    });
  }

  Future<void> _upload() async {
    final path = _samplePath;
    if (path == null || _seconds < _minSeconds) return;
    setState(() => _uploading = true);
    try {
      await ref.read(voiceDataSourceProvider).clone([path]);
      if (!mounted) return;
      _discardSample();
      ref.invalidate(voiceProfileProvider);
      showMessage(context, 'Tu voz está lista. Pruébala abajo.');
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _deleteVoice() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkMatter,
        title: const Text('¿Borrar tu voz?'),
        content: const Text(
          'Se borra tu voz clonada de Nexus y de nuestro proveedor de voz. '
          'Para volver a usarla tendrás que grabarla de nuevo.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.errorFlare),
            child: const Text('Borrar'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _deleting = true);
    try {
      await ref.read(voiceDataSourceProvider).deleteVoice();
      ref.invalidate(voiceProfileProvider);
      if (mounted) showMessage(context, 'Borramos tu voz.');
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  Future<void> _speak() async {
    final text = _testController.text.trim();
    if (text.isEmpty) return;
    setState(() => _speaking = true);
    try {
      final bytes = await ref.read(voiceDataSourceProvider).speak(text);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/voz_prueba.mp3');
      await file.writeAsBytes(bytes, flush: true);
      await _player.stop();
      await _player.play(DeviceFileSource(file.path));
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _speaking = false);
    }
  }

  String _clock(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(voiceProfileProvider);
    final ready = profile.value?.isReady ?? false;
    final busy = _uploading || _recording;

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(title: const Text('Tu voz')),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.space16),
        children: [
          NexusGlassContainer(
            child: Column(
              children: [
                const Icon(Icons.record_voice_over,
                    size: 40, color: AppColors.nexusBlue),
                const SizedBox(height: AppDimensions.space12),
                Text(
                  ready ? 'Ya tienes tu voz' : 'Crea tu voz',
                  style: AppTypography.headlineSmall
                      .copyWith(color: AppColors.textPrimary),
                ),
                const SizedBox(height: AppDimensions.space8),
                Text(
                  ready
                      ? 'Puedes probarla o grabar de nuevo para reemplazarla.'
                      : 'Lee el texto en voz alta en un lugar tranquilo. '
                          'Con 30 segundos o más suena mejor.',
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium
                      .copyWith(color: AppColors.textSecondary),
                ),
                if (profile.hasError) ...[
                  const SizedBox(height: AppDimensions.space8),
                  Text(
                    friendlyError(profile.error!),
                    textAlign: TextAlign.center,
                    style: AppTypography.bodySmall
                        .copyWith(color: AppColors.errorFlare),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.space16),
          NexusCard(
            padding: const EdgeInsets.all(AppDimensions.space24),
            child: Text(
              '“$_script”',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppDimensions.space24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_samplePath != null && !_recording) ...[
                IconButton(
                  tooltip: _playingSample ? 'Detener' : 'Escuchar grabación',
                  icon: Icon(_playingSample ? Icons.stop : Icons.play_arrow),
                  iconSize: 40,
                  color: AppColors.nexusBlue,
                  onPressed: _uploading ? null : _togglePlaySample,
                ),
                const SizedBox(width: 24),
              ],
              Semantics(
                button: true,
                label: _recording ? 'Detener grabación' : 'Grabar',
                child: GestureDetector(
                  onTap: _uploading
                      ? null
                      : (_recording ? _stopRecording : _startRecording),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (_recording
                              ? AppColors.errorFlare
                              : AppColors.nexusBlue)
                          .withValues(alpha: 0.2),
                      border: Border.all(
                        color: _recording
                            ? AppColors.errorFlare
                            : AppColors.nexusBlue,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      _recording ? Icons.stop : Icons.mic,
                      size: 44,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              if (_samplePath != null && !_recording) ...[
                const SizedBox(width: 24),
                IconButton(
                  tooltip: 'Descartar grabación',
                  icon: const Icon(Icons.delete_outline),
                  iconSize: 32,
                  color: AppColors.errorFlare,
                  onPressed: _uploading ? null : _discardSample,
                ),
              ],
            ],
          ),
          const SizedBox(height: AppDimensions.space12),
          Text(
            _recording
                ? 'Grabando ${_clock(_seconds)}'
                : _samplePath != null
                    ? 'Grabación de ${_clock(_seconds)}'
                    : 'Toca el micrófono para empezar',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium.copyWith(
              color: _recording ? AppColors.errorFlare : AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: AppDimensions.space16),
          // La voz es un dato biométrico: hace falta una autorización expresa.
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _consent,
            onChanged: busy ? null : (v) => setState(() => _consent = v ?? false),
            title: Text(
              'Autorizo a Nexus a usar esta grabación de mi propia voz para crear '
              'una voz sintética. La procesa ElevenLabs y puedo borrarla cuando quiera.',
              style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: AppDimensions.space8),
          NexusButton(
            text: ready ? 'Reemplazar mi voz' : 'Crear mi voz',
            isLoading: _uploading,
            onPressed: _samplePath != null && !busy && _consent && _seconds >= _minSeconds
                ? _upload
                : null,
          ),
          if (ready) ...[
            const SizedBox(height: AppDimensions.space32),
            Text(
              'Prueba tu voz',
              style: AppTypography.titleMedium
                  .copyWith(color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppDimensions.space8),
            TextField(
              controller: _testController,
              maxLength: 1000,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Escribe lo que quieres escuchar',
              ),
            ),
            const SizedBox(height: AppDimensions.space8),
            NexusButton(
              text: 'Escuchar',
              icon: Icons.volume_up,
              type: NexusButtonType.secondary,
              isLoading: _speaking,
              onPressed: _speaking || busy ? null : _speak,
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              'Lo que escuchas es una voz generada con IA, no una grabación real.',
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
            ),
            const SizedBox(height: AppDimensions.space24),
            TextButton.icon(
              onPressed: _deleting || busy ? null : _deleteVoice,
              style: TextButton.styleFrom(foregroundColor: AppColors.errorFlare),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Borrar mi voz'),
            ),
          ],
        ],
      ),
    );
  }
}
