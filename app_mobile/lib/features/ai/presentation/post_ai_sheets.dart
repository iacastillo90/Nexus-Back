import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/widgets/state_views.dart';
import '../data/ai_datasource.dart';

/// Resumen de los comentarios, hecho por Echo.
Future<void> showCommentSummary(BuildContext context, String postId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.deepSpace,
    builder: (_) => _SummarySheet(postId: postId),
  );
}

final _summaryProvider = FutureProvider.autoDispose.family<CommentSummary, String>(
  (ref, postId) => ref.watch(aiDataSourceProvider).summarize(postId),
);

class _SummarySheet extends ConsumerWidget {
  const _SummarySheet({required this.postId});
  final String postId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(_summaryProvider(postId));
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space16),
        child: summary.when(
          loading: () => const SizedBox(height: 160, child: LoadingView()),
          error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(_summaryProvider(postId))),
          data: (s) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Resumen de los comentarios', style: AppTypography.titleLarge),
              const SizedBox(height: AppDimensions.space4),
              Text(
                'Hecho por la IA de Nexus con ${s.commentCount} comentarios. Tono: ${toneLabel(s.sentiment)}.',
                style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
              ),
              const SizedBox(height: AppDimensions.space12),
              Text(s.summary, style: AppTypography.bodyMedium),
              if (s.keyPoints.isNotEmpty) ...[
                const SizedBox(height: AppDimensions.space12),
                for (final k in s.keyPoints)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppDimensions.space4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('•  '),
                        Expanded(child: Text(k, style: AppTypography.bodyMedium)),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Escuchar una publicación leída con una voz.
Future<void> showListenSheet(BuildContext context, {required String postId, required bool isAuthor}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.deepSpace,
    builder: (_) => _ListenSheet(postId: postId, isAuthor: isAuthor),
  );
}

final _voicesProvider = FutureProvider.autoDispose<List<String>>(
  (ref) => ref.watch(aiDataSourceProvider).voices(),
);

class _ListenSheet extends ConsumerStatefulWidget {
  const _ListenSheet({required this.postId, required this.isAuthor});
  final String postId;
  final bool isAuthor;

  @override
  ConsumerState<_ListenSheet> createState() => _ListenSheetState();
}

class _ListenSheetState extends ConsumerState<_ListenSheet> {
  final _player = AudioPlayer();
  String? _voice;
  bool _loading = false;
  bool _playing = false;

  @override
  void initState() {
    super.initState();
    _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _playing = false);
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _play(String voice) async {
    if (_playing) {
      await _player.stop();
      setState(() => _playing = false);
      return;
    }
    setState(() => _loading = true);
    try {
      final bytes = await ref.read(aiDataSourceProvider).postAudio(widget.postId, voice);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/post_${widget.postId}_$voice.mp3');
      await file.writeAsBytes(bytes, flush: true);
      await _player.play(DeviceFileSource(file.path));
      if (mounted) setState(() => _playing = true);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _clear() async {
    try {
      await ref.read(aiDataSourceProvider).deletePostAudio(widget.postId);
      if (mounted) showMessage(context, 'Borramos los audios guardados. Se crean de nuevo al escuchar.');
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final voices = ref.watch(_voicesProvider);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Escuchar la publicación', style: AppTypography.titleLarge),
            const SizedBox(height: AppDimensions.space4),
            Text(
              'La lee una voz sintética. La primera vez que se crea un audio cuenta en tu cuota.',
              style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
            ),
            const SizedBox(height: AppDimensions.space12),
            voices.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(_voicesProvider)),
              data: (list) {
                final voice = _voice ?? (list.isEmpty ? null : list.first);
                return Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: voice,
                        decoration: const InputDecoration(labelText: 'Voz'),
                        items: [for (final v in list) DropdownMenuItem(value: v, child: Text(v))],
                        onChanged: (v) => setState(() => _voice = v),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space12),
                    IconButton.filled(
                      tooltip: _playing ? 'Detener' : 'Escuchar',
                      onPressed: voice == null || _loading ? null : () => _play(voice),
                      icon: _loading
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : Icon(_playing ? Icons.stop : Icons.play_arrow),
                    ),
                  ],
                );
              },
            ),
            if (widget.isAuthor) ...[
              const SizedBox(height: AppDimensions.space12),
              TextButton.icon(
                onPressed: _clear,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Borrar los audios guardados de esta publicación'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
