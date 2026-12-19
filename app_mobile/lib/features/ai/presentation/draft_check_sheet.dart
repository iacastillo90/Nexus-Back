import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/widgets/state_views.dart';
import '../data/ai_datasource.dart';

/// Revisa un borrador antes de publicarlo: el tono y cómo puede recibirse.
Future<void> showDraftCheck(BuildContext context, String text) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.deepSpace,
    builder: (_) => _DraftCheckSheet(text: text),
  );
}

class _DraftCheckSheet extends ConsumerStatefulWidget {
  const _DraftCheckSheet({required this.text});
  final String text;

  @override
  ConsumerState<_DraftCheckSheet> createState() => _DraftCheckSheetState();
}

class _DraftCheckSheetState extends ConsumerState<_DraftCheckSheet> {
  String? _tone;
  EchoPrediction? _prediction;
  bool _loadingTone = false;
  bool _loadingPrediction = false;

  Future<void> _checkTone() async {
    setState(() => _loadingTone = true);
    try {
      final tone = await ref.read(aiDataSourceProvider).sentiment(widget.text);
      if (mounted) setState(() => _tone = tone);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _loadingTone = false);
    }
  }

  Future<void> _predict() async {
    setState(() => _loadingPrediction = true);
    try {
      final p = await ref.read(aiDataSourceProvider).predict(widget.text);
      if (mounted) setState(() => _prediction = p);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _loadingPrediction = false);
    }
  }

  Color _toneColor(String tone) => switch (tone) {
        'positive' => AppColors.karmaVerified,
        'negative' => AppColors.errorFlare,
        _ => AppColors.textSecondary,
      };

  @override
  Widget build(BuildContext context) {
    final p = _prediction;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Revisar antes de publicar', style: AppTypography.titleLarge),
            const SizedBox(height: AppDimensions.space4),
            Text(
              'Lo revisa la IA de Nexus. Cada revisión cuenta en tu cuota diaria.',
              style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
            ),
            const SizedBox(height: AppDimensions.space16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.mood_outlined),
              title: const Text('Tono del texto'),
              subtitle: _tone == null
                  ? const Text('Positivo, neutral o negativo')
                  : Text(toneLabel(_tone!), style: TextStyle(color: _toneColor(_tone!))),
              trailing: _loadingTone
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : TextButton(onPressed: _checkTone, child: Text(_tone == null ? 'Revisar' : 'Otra vez')),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.insights_outlined),
              title: const Text('Echo: cómo puede recibirse'),
              subtitle: p == null
                  ? const Text('Una estimación de "me gusta" y comentarios')
                  : Text('Unos ${p.estimatedLikes} "me gusta" y ${p.estimatedComments} comentarios'),
              trailing: _loadingPrediction
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : TextButton(onPressed: _predict, child: Text(p == null ? 'Estimar' : 'Otra vez')),
            ),
            if (p != null) ...[
              if (p.advice.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppDimensions.space12),
                  decoration: BoxDecoration(
                    color: AppColors.nexusBlue.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(p.advice, style: AppTypography.bodyMedium),
                ),
              const SizedBox(height: AppDimensions.space8),
              Text(
                p.basedOn == 0
                    ? 'Es una estimación general: todavía no hay publicaciones tuyas parecidas.'
                    : 'Estimado con ${p.basedOn} publicaciones tuyas parecidas. Es una guía, no una promesa.',
                style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
