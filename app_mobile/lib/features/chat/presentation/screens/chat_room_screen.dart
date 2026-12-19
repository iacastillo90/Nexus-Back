import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/message_entity.dart';
import '../providers/chat_providers.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_composer.dart';
import '../widgets/reply_assist.dart';

/// Chat con otra persona ([userId] es el id de esa persona).
class ChatRoomScreen extends ConsumerStatefulWidget {
  const ChatRoomScreen({required this.userId, super.key});

  final String userId;

  @override
  ConsumerState<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends ConsumerState<ChatRoomScreen> {
  final _scroll = ScrollController();
  final _composer = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        ref.read(chatMessagesProvider(widget.userId).notifier).loadOlder();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _composer.dispose();
    super.dispose();
  }

  Future<bool> _send(String text) async {
    final error = await ref.read(chatMessagesProvider(widget.userId).notifier).sendMessage(text);
    if (error != null) {
      if (mounted) showMessage(context, error, isError: true);
      return false;
    }
    if (_scroll.hasClients) {
      _scroll.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
    return true;
  }

  Future<void> _confirmDelete(MessageEntity message) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Borrar este mensaje?'),
        content: const Text('Se borra para las dos personas.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Borrar')),
        ],
      ),
    );
    if (ok != true) return;
    final error = await ref.read(chatMessagesProvider(widget.userId).notifier).deleteMessage(message.id);
    if (error != null && mounted) showMessage(context, error, isError: true);
  }

  @override
  Widget build(BuildContext context) {
    final conversation = ref.watch(chatConversationProvider(widget.userId)).value;
    final messages = ref.watch(chatMessagesProvider(widget.userId));
    final me = ref.watch(currentUserProvider);
    final typing = ref.watch(typingIndicatorProvider)[widget.userId] ?? false;

    final subtitle = typing ? 'escribiendo…' : (conversation?.statusText ?? '');

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        backgroundColor: AppColors.darkMatter,
        titleSpacing: 0,
        title: InkWell(
          onTap: () => context.push('/u/${widget.userId}'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(conversation?.participantName ?? 'Chat'),
              if (subtitle.isNotEmpty)
                Text(subtitle, style: AppTypography.labelSmall.copyWith(color: AppColors.textSecondary)),
            ],
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Ver perfil',
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push('/u/${widget.userId}'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.when(
              loading: () => const LoadingView(),
              error: (e, _) => ErrorView(
                error: e,
                onRetry: () => ref.invalidate(chatConversationProvider(widget.userId)),
              ),
              data: (list) {
                if (list.isEmpty) {
                  return const EmptyView(
                    icon: Icons.waving_hand_outlined,
                    title: 'Empieza la conversación',
                    message: 'Escribe el primer mensaje.',
                  );
                }
                return ListView.builder(
                  controller: _scroll,
                  reverse: true,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final m = list[i];
                    final own = me != null && m.senderId == me.id;
                    return MessageBubble(
                      message: m,
                      isOwn: own,
                      onLongPress: own && !m.isSending ? () => _confirmDelete(m) : null,
                    );
                  },
                );
              },
            ),
          ),
          if (me != null)
            Builder(builder: (context) {
              final list = messages.value ?? const [];
              // La lista viene de la más nueva a la más vieja.
              final last = list.isEmpty ? null : list.first;
              if (last == null || last.senderId == me.id || last.content.trim().isEmpty) {
                return const SizedBox.shrink();
              }
              return ReplyAssist(
                senderId: widget.userId,
                message: last.content,
                onPick: (text) {
                  _composer.text = text;
                  _composer.selection = TextSelection.collapsed(offset: text.length);
                },
              );
            }),
          ChatComposer(
            controller: _composer,
            enabled: messages.hasValue,
            onSend: _send,
            onTyping: () => ref.read(chatMessagesProvider(widget.userId).notifier).startTyping(),
          ),
        ],
      ),
    );
  }
}
