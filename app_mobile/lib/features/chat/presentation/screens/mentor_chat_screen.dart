import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/time_format.dart';
import '../../../../core/widgets/state_views.dart';
import '../../data/models/mentor.dart';
import '../providers/chat_providers.dart';
import '../widgets/chat_composer.dart';
import 'ai_agents_hub_screen.dart';

/// Conversación con un mentor de IA. Se guarda solo mientras la app está abierta.
class MentorChatScreen extends ConsumerWidget {
  const MentorChatScreen({required this.mentorId, this.mentor, super.key});

  final String mentorId;
  final Mentor? mentor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = mentor ??
        ref.watch(mentorsProvider).value?.where((m) => m.id == mentorId).firstOrNull;
    final chat = ref.watch(mentorChatProvider(mentorId));
    final color = mentorColor(mentorId);

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        backgroundColor: AppColors.darkMatter,
        title: Text(info == null ? 'Mentor' : '${info.emoji}  ${info.name}'),
      ),
      body: Column(
        children: [
          Expanded(
            child: chat.turns.isEmpty && !chat.waiting
                ? EmptyView(
                    icon: Icons.psychology_outlined,
                    title: info == null ? 'Escribe tu pregunta' : 'Habla con ${info.name}',
                    message: info?.description,
                  )
                : ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    itemCount: chat.turns.length + (chat.waiting ? 1 : 0),
                    itemBuilder: (context, i) {
                      if (chat.waiting && i == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 16, bottom: 8),
                          child: Text('${info?.name ?? 'El mentor'} está escribiendo…',
                              style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary)),
                        );
                      }
                      final t = chat.turns[i - (chat.waiting ? 1 : 0)];
                      return _Bubble(turn: t, color: color);
                    },
                  ),
          ),
          ChatComposer(
            enabled: !chat.waiting,
            hint: 'Escribe tu pregunta',
            onSend: (text) async {
              final error = await ref.read(mentorChatProvider(mentorId).notifier).send(text);
              if (error != null && context.mounted) showMessage(context, error, isError: true);
              return true; // El turno fallido queda visible en la conversación.
            },
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.turn, required this.color});

  final MentorTurn turn;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final mine = !turn.fromMentor;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(left: mine ? 64 : 16, right: mine ? 16 : 64, bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: mine ? AppColors.nexusBlue : color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: mine ? null : Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Column(
          crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(turn.content,
                style: AppTypography.bodyMedium.copyWith(color: mine ? AppColors.voidBlack : AppColors.textPrimary)),
            const SizedBox(height: 4),
            Text(
              turn.failed ? 'No se envió' : clockTime(turn.at),
              style: AppTypography.labelSmall.copyWith(
                color: turn.failed ? AppColors.errorFlare : (mine ? AppColors.deepSpace : AppColors.textTertiary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
