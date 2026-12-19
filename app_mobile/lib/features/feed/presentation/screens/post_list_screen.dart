import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/share_post.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/entities/post_entity.dart';
import '../providers/feed_providers.dart';
import '../widgets/post_card.dart';

/// Listas de publicaciones que no son el feed principal.
enum PostListSource {
  /// Las que la persona guardó.
  saved('/posts/bookmarks', 'Guardados'),

  /// Ordenadas según el tono de lo que sueles publicar.
  forYou('/feed/neuro', 'Para ti');

  const PostListSource(this.path, this.title);
  final String path;
  final String title;
}

/// Una lista paginada con "me gusta" y guardar optimistas.
class PostList extends AsyncNotifier<List<PostEntity>> {
  PostList(this.source);

  final PostListSource source;
  static const int pageSize = 15;
  int _offset = 0;
  bool _hasMore = true;
  bool _loadingMore = false;

  @override
  Future<List<PostEntity>> build() {
    _offset = 0;
    _hasMore = true;
    return _page(0);
  }

  Future<List<PostEntity>> _page(int offset) async {
    final models = await ref.read(feedRemoteDataSourceProvider).getPostList(
          path: source.path,
          offset: offset,
          limit: pageSize,
        );
    _offset = offset + models.length;
    _hasMore = models.length >= pageSize;
    return models.map((m) => m.toEntity()).toList();
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (!_hasMore || _loadingMore || current == null) return;
    _loadingMore = true;
    try {
      final more = await _page(_offset);
      state = AsyncData([...current, ...more]);
    } catch (_) {
      // Se queda lo que ya se ve; el próximo scroll lo intenta de nuevo.
    } finally {
      _loadingMore = false;
    }
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(() => _page(0));
  }

  Future<void> toggleLike(String postId) async {
    final current = state.value ?? [];
    final i = current.indexWhere((p) => p.id == postId);
    if (i == -1) return;
    final post = current[i];
    state = AsyncData([...current]
      ..[i] = post.copyWith(
        isLiked: !post.isLiked,
        likesCount: post.likesCount + (post.isLiked ? -1 : 1),
      ));
    final repo = ref.read(feedRepositoryProvider);
    final result = post.isLiked ? await repo.unlikePost(postId) : await repo.likePost(postId);
    result.fold((_) => state = AsyncData(current), (_) {});
  }

  /// En Guardados, quitar el marcador saca la publicación de la lista.
  Future<void> toggleBookmark(String postId) async {
    final current = state.value ?? [];
    final i = current.indexWhere((p) => p.id == postId);
    if (i == -1) return;
    final post = current[i];
    final removing = post.isBookmarked;
    if (removing && source == PostListSource.saved) {
      state = AsyncData([...current]..removeAt(i));
    } else {
      state = AsyncData([...current]..[i] = post.copyWith(isBookmarked: !post.isBookmarked));
    }
    final repo = ref.read(feedRepositoryProvider);
    final result = removing ? await repo.unbookmarkPost(postId) : await repo.bookmarkPost(postId);
    result.fold((_) => state = AsyncData(current), (_) {});
  }
}

final postListProvider =
    AsyncNotifierProvider.autoDispose.family<PostList, List<PostEntity>, PostListSource>(
  PostList.new,
);

class PostListScreen extends ConsumerWidget {
  const PostListScreen({required this.source, super.key});

  final PostListSource source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(postListProvider(source));
    final notifier = ref.read(postListProvider(source).notifier);

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: Text(source.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: posts.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(postListProvider(source))),
        data: (list) => RefreshIndicator(
          onRefresh: notifier.refresh,
          color: AppColors.nexusBlue,
          child: list.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [_empty(source)],
                )
              : NotificationListener<ScrollNotification>(
                  onNotification: (n) {
                    if (n.metrics.pixels >= n.metrics.maxScrollExtent - 300) notifier.loadMore();
                    return false;
                  },
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final post = list[i];
                      return PostCard(
                        post: post,
                        onTap: () => context.push('/post/${post.id}'),
                        onComment: () => context.push('/post/${post.id}'),
                        onLike: () => notifier.toggleLike(post.id),
                        onBookmark: () => notifier.toggleBookmark(post.id),
                        onShare: () => sharePost(post),
                      );
                    },
                  ),
                ),
        ),
      ),
    );
  }

  Widget _empty(PostListSource source) => switch (source) {
        PostListSource.saved => const EmptyView(
            icon: Icons.bookmark_border,
            title: 'Todavía no guardas nada',
            message: 'Toca el marcador de una publicación para encontrarla aquí después.',
          ),
        PostListSource.forYou => const EmptyView(
            icon: Icons.auto_awesome,
            title: 'Nada nuevo por ahora',
            message: 'Aquí verás publicaciones del último día elegidas para ti.',
          ),
      };
}
