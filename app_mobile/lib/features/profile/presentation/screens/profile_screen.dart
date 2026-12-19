import 'package:flutter/material.dart';
import '../../../../core/utils/share_post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../moderation/moderation.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../feed/presentation/providers/feed_providers.dart';
import '../../../feed/presentation/widgets/post_card.dart';
import '../../domain/entities/profile_entity.dart';
import '../providers/profile_providers.dart';
import '../utils/karma_labels.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_stats_row.dart';

/// Perfil propio (sin [userId]) o de otra persona.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({this.userId, super.key});

  final String? userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(currentUserProvider);
    final isMe = userId == null || userId == 'me' || userId == me?.id;

    final AsyncValue<ProfileEntity> profileState =
        isMe ? ref.watch(currentProfileProvider) : ref.watch(userProfileProvider(userId!));

    Future<void> refresh() async {
      if (isMe) {
        await ref.read(currentProfileProvider.notifier).refresh();
      } else {
        await ref.read(userProfileProvider(userId!).notifier).refresh();
      }
      final id = profileState.value?.id;
      if (id != null) await ref.read(userPostsProvider(id).notifier).refresh();
    }

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(isMe ? 'Mi perfil' : (profileState.value?.username ?? 'Perfil')),
        actions: [
          if (isMe)
            IconButton(
              tooltip: 'Guardados',
              icon: const Icon(Icons.bookmark_border),
              onPressed: () => context.push('/saved'),
            ),
          if (isMe)
            IconButton(
              tooltip: 'Ajustes',
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.push('/profile/settings'),
            ),
          if (!isMe && profileState.value != null)
            PopupMenuButton<String>(
              tooltip: 'Más opciones',
              onSelected: (value) async {
                final profile = profileState.value!;
                if (value == 'report') {
                  await showReportSheet(context, ref, userId: profile.id);
                } else if (value == 'block') {
                  final blocked = await confirmBlock(context, ref,
                      userId: profile.id, username: profile.username);
                  if (blocked && context.mounted && context.canPop()) context.pop();
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'report', child: Text('Reportar cuenta')),
                PopupMenuItem(value: 'block', child: Text('Bloquear')),
              ],
            ),
        ],
      ),
      body: profileState.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: refresh),
        data: (profile) => RefreshIndicator(
          onRefresh: refresh,
          color: AppColors.nexusBlue,
          child: _ProfileBody(profile: profile, isMe: isMe),
        ),
      ),
    );
  }
}

class _ProfileBody extends ConsumerWidget {
  const _ProfileBody({required this.profile, required this.isMe});

  final ProfileEntity profile;
  final bool isMe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(userPostsProvider(profile.id));
    final postsNotifier = ref.read(userPostsProvider(profile.id).notifier);

    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n.metrics.pixels >= n.metrics.maxScrollExtent - 300) postsNotifier.loadMore();
        return false;
      },
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: ProfileHeader(
              coverImage: profile.coverImage,
              avatar: profile.avatar,
              username: profile.username,
              displayName: profile.displayName,
              bio: profile.bio,
              location: profile.location,
              website: profile.website,
              memberSince: profile.memberSince,
              karmaScore: karmaRatio(profile.karma.totalScore),
              isCurrentUser: isMe,
              isFollowing: profile.isFollowing ?? false,
              onAvatarTap: () => context.push('/karma/${profile.id}'),
              onEditProfile: () => context.push('/profile/edit'),
              onMessage: () => context.push('/chat/${profile.id}'),
              onToggleFollow: () async {
                final error = await ref.read(userProfileProvider(profile.id).notifier).toggleFollow();
                if (error != null && context.mounted) showMessage(context, error, isError: true);
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.space16),
              child: _KarmaChip(profile: profile),
            ),
          ),
          SliverToBoxAdapter(
            child: ProfileStatsRow(
              postsCount: profile.postsCount,
              followersCount: profile.followersCount,
              followingCount: profile.followingCount,
              onFollowersTap: () => context.push('/u/${profile.id}/followers'),
              onFollowingTap: () => context.push('/u/${profile.id}/following'),
            ),
          ),
          const SliverToBoxAdapter(child: Divider(height: 32, color: AppColors.carbonFiber)),
          ...posts.when(
            loading: () => [const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(32), child: LoadingView()))],
            error: (e, _) => [
              SliverToBoxAdapter(
                child: ErrorView(error: e, onRetry: () => postsNotifier.refresh()),
              ),
            ],
            data: (list) {
              if (list.isEmpty) {
                return [
                  SliverToBoxAdapter(
                    child: EmptyView(
                      icon: Icons.dynamic_feed_outlined,
                      title: isMe ? 'Todavía no publicas nada' : 'Sin publicaciones',
                      message: isMe ? 'Lo que publiques aparecerá aquí.' : null,
                      action: isMe
                          ? FilledButton.icon(
                              onPressed: () => context.push('/home/create-post'),
                              icon: const Icon(Icons.add),
                              label: const Text('Crear publicación'),
                            )
                          : null,
                    ),
                  ),
                ];
              }
              return [
                SliverList.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final post = list[i];
                    return PostCard(
                      post: post,
                      onTap: () => context.push('/post/${post.id}'),
                      onComment: () => context.push('/post/${post.id}'),
                      onLike: () => postsNotifier.toggleLike(post.id),
                      onBookmark: () => postsNotifier.toggleBookmark(post.id),
                      onShare: () => sharePost(post),
                    );
                  },
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ];
            },
          ),
        ],
      ),
    );
  }
}

class _KarmaChip extends StatelessWidget {
  const _KarmaChip({required this.profile});

  final ProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    final karma = profile.karma;
    final color = karmaTierColor(karma.tier);
    return Semantics(
      button: true,
      label: 'Karma ${karma.totalScore}, ${karmaTierLabel(karma.tier)}',
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/karma/${profile.id}'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              Icon(Icons.auto_awesome, color: color, size: 20),
              const SizedBox(width: 12),
              Text(
                '${karma.totalScore}',
                style: AppTypography.titleLarge.copyWith(color: color, fontWeight: FontWeight.w700),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  karmaTierLabel(karma.tier),
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}
