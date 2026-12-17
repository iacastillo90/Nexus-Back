import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/state_views.dart';
import '../../data/models/mentor.dart';
import '../providers/chat_providers.dart';

/// Color de cada mentor; los nuevos usan el azul de la app.
Color mentorColor(String id) => switch (id) {
      'luma' => AppColors.cyberPurple,
      'nova' => AppColors.nexusBlue,
      'kai' => AppColors.karmaNewcomer,
      _ => AppColors.nexusBlue,
    };

/// Lista de mentores de IA.
class AIAgentsHubScreen extends ConsumerWidget {
  const AIAgentsHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mentors = ref.watch(mentorsProvider);
    return mentors.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(mentorsProvider)),
      data: (list) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Conversa con una IA. Sus respuestas pueden equivocarse y no reemplazan a un profesional.',
            style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < list.length; i++)
            _MentorCard(mentor: list[i])
                .animate()
                .fadeIn(duration: 400.ms, delay: (120 * i).ms)
                .slideX(begin: 0.1, end: 0),
        ],
      ),
    );
  }
}

class _MentorCard extends StatelessWidget {
  const _MentorCard({required this.mentor});

  final Mentor mentor;

  @override
  Widget build(BuildContext context) {
    final color = mentorColor(mentor.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => context.push('/mentor/${mentor.id}', extra: mentor),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withValues(alpha: 0.5)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: color.withValues(alpha: 0.15),
                  child: Text(mentor.emoji, style: const TextStyle(fontSize: 28)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mentor.name,
                          style: AppTypography.titleMedium.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
                      Text(mentor.role, style: AppTypography.labelSmall.copyWith(color: color)),
                      const SizedBox(height: 6),
                      Text(
                        mentor.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.textTertiary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
