import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../ai/data/ai_datasource.dart';

final communityToneProvider = FutureProvider.autoDispose<Map<String, int>>(
  (ref) => ref.watch(aiDataSourceProvider).communityTone(),
);

/// Qué parte de las publicaciones de la comunidad es positiva, neutral o negativa.
class CommunityToneCard extends ConsumerWidget {
  const CommunityToneCard({super.key});

  static const _rows = [
    ('positive', 'Positivas', AppColors.karmaVerified),
    ('neutral', 'Neutras', AppColors.textSecondary),
    ('negative', 'Negativas', AppColors.errorFlare),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tone = ref.watch(communityToneProvider).value;
    if (tone == null) return const SizedBox.shrink();
    final total = tone.values.fold<int>(0, (a, b) => a + b);
    if (total == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(AppDimensions.space16),
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.glassLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tono de la comunidad', style: AppTypography.titleMedium),
          const SizedBox(height: AppDimensions.space4),
          Text('$total publicaciones analizadas',
              style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary)),
          const SizedBox(height: AppDimensions.space12),
          for (final (key, label, color) in _rows) ...[
            Row(
              children: [
                SizedBox(width: 90, child: Text(label, style: AppTypography.bodyMedium)),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (tone[key] ?? 0) / total,
                      minHeight: 8,
                      color: color,
                      backgroundColor: AppColors.carbonFiber,
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.space8),
                SizedBox(
                  width: 40,
                  child: Text('${((tone[key] ?? 0) * 100 / total).round()}%',
                      textAlign: TextAlign.end, style: AppTypography.bodySmall),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space8),
          ],
        ],
      ),
    );
  }
}
