import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../providers/feed_providers.dart';
import '../widgets/post_card.dart';
import '../widgets/post_card_shimmer.dart';
import 'package:share_plus/share_plus.dart';

/// 📰 **Pantalla de Feed Principal**
///
/// Muestra el flujo infinito de publicaciones.
///
/// **Características:**
/// - Infinite Scroll (carga automática al llegar al final).
/// - Pull-to-Refresh.
/// - Manejo de estados (Loading, Error, Empty, Data).
/// - Navegación a detalles de post y creación.
class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// 📜 **Listener de Scroll**
  ///
  /// Detecta cuando el usuario se acerca al final de la lista (200px)
  /// para disparar la carga de más posts.
  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Load more when 200px from bottom
      ref.read(feedControllerProvider.notifier).loadMore();
    }
  }

  /// 🔄 **Refrescar Feed**
  Future<void> _onRefresh() async {
    await ref.read(feedControllerProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final feedState = ref.watch(feedControllerProvider);
    final hasMore = ref.read(feedControllerProvider.notifier).hasMore;

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              AppColors.nexusBlue,
              AppColors.cyberPurple,
            ],
          ).createShader(bounds),
          child: Text(
            'NEXUS',
            style: AppTypography.headlineMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.place_outlined, color: AppColors.plasmaGreen),
            onPressed: () => context.push('/layers'),
            tooltip: 'Cerca de ti',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.holoRose),
            onPressed: () => context.push('/notifications'),
            tooltip: 'Notificaciones',
          ),
        ],
      ),
      body: feedState.when(
        data: (posts) {
          if (posts.isEmpty) {
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 120),
                  EmptyView(
                    icon: Icons.hub_outlined,
                    title: 'Aún no hay publicaciones',
                    message: 'Publica algo o busca personas a quien seguir.',
                    action: OutlinedButton.icon(
                      onPressed: () => context.push('/home/create-post'),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Publicar'),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            color: AppColors.nexusBlue,
            backgroundColor: AppColors.darkMatter,
            child: ListView.builder(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              scrollCacheExtent: const ScrollCacheExtent.pixels(500), // Optimize scrolling by preloading items
              itemCount: posts.length + (hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == posts.length) {
                  // Loading indicator at bottom
                  return const Padding(
                    padding: EdgeInsets.all(AppDimensions.space16),
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.nexusBlue,
                        ),
                      ),
                    ),
                  );
                }

                final post = posts[index];

                return PostCard(
                  post: post,
                  onLike: () {
                    ref
                        .read(feedControllerProvider.notifier)
                        .toggleLike(post.id);
                  },
                  onComment: () {
                    context.push('/post/${post.id}');
                  },
                  onShare: () {
                    SharePlus.instance.share(ShareParams(
                      text: '@${post.username ?? 'nexus'} en Nexus:\n\n${post.content}',
                    ));
                  },
                  onBookmark: () {
                    ref
                        .read(feedControllerProvider.notifier)
                        .toggleBookmark(post.id);
                  },
                  onTap: () {
                    context.push('/post/${post.id}');
                  },
                );
              },
            ),
          );
        },
        loading: () => ListView.builder(
          itemCount: 3,
          itemBuilder: (context, index) => const PostCardShimmer(),
        ),
        error: (error, stack) => ErrorView(error: error, onRetry: _onRefresh),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Publicar',
        onPressed: () => context.push('/home/create-post'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
