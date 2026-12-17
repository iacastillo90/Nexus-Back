import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/nexus_network_image.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/conversation_entity.dart';
import '../providers/chat_providers.dart';
import 'ai_agents_hub_screen.dart';

/// Chats con personas y con los mentores de IA.
class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.voidBlack,
        appBar: AppBar(
          title: const Text('Mensajes'),
          bottom: const TabBar(
            indicatorColor: AppColors.nexusBlue,
            labelColor: AppColors.nexusBlue,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: 'Chats'),
              Tab(text: 'Mentores IA'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ConversationList(),
            AIAgentsHubScreen(),
          ],
        ),
      ),
    );
  }
}

class _ConversationList extends ConsumerWidget {
  const _ConversationList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversations = ref.watch(conversationsProvider);
    Future<void> refresh() => ref.read(conversationsProvider.notifier).refresh();

    return conversations.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(error: e, onRetry: refresh),
      data: (list) {
        if (list.isEmpty) {
          return EmptyView(
            icon: Icons.forum_outlined,
            title: 'Todavía no tienes chats',
            message: 'Busca a alguien y escríbele desde su perfil.',
            action: OutlinedButton.icon(
              onPressed: () => context.go('/search'),
              icon: const Icon(Icons.search),
              label: const Text('Buscar personas'),
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: refresh,
          color: AppColors.nexusBlue,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: list.length,
            separatorBuilder: (_, __) => const Divider(height: 1, color: AppColors.carbonFiber, indent: 72),
            itemBuilder: (context, i) => _ConversationTile(conversation: list[i]),
          ),
        );
      },
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.conversation});

  final ConversationEntity conversation;

  @override
  Widget build(BuildContext context) {
    final c = conversation;
    final name = c.participantName;
    return ListTile(
      onTap: () => context.push('/chat/${c.participantId}'),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.darkMatter,
            child: c.participantAvatar == null
                ? Text(name.isEmpty ? '?' : name[0].toUpperCase(),
                    style: const TextStyle(color: AppColors.textPrimary))
                : ClipOval(child: NexusNetworkImage(imageUrl: c.participantAvatar!, width: 48, height: 48)),
          ),
          if (c.isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColors.plasmaGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.voidBlack, width: 2),
                ),
              ),
            ),
        ],
      ),
      title: Text(name, style: AppTypography.titleSmall.copyWith(color: AppColors.textPrimary)),
      subtitle: Text(
        c.lastMessage ?? 'Sin mensajes todavía',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.bodySmall.copyWith(
          color: c.hasUnread ? AppColors.textPrimary : AppColors.textSecondary,
          fontWeight: c.hasUnread ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(c.timeAgo, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
          if (c.hasUnread) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: AppColors.nexusBlue, borderRadius: BorderRadius.circular(10)),
              child: Text(
                c.unreadCount > 99 ? '99+' : '${c.unreadCount}',
                semanticsLabel: '${c.unreadCount} sin leer',
                style: AppTypography.labelSmall.copyWith(color: AppColors.voidBlack),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
