import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/storage/cache_service.dart';
import '../../domain/entities/comment_entity.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/feed_repository.dart';
import '../datasources/feed_remote_datasource.dart';
import '../models/post_model.dart';

/// Repositorio del feed: primero la red y, sin conexión, la última portada guardada.
///
/// Las acciones (likes, guardados) no se encolan: si fallan devuelven el error
/// para que la pantalla deshaga el cambio que mostró de forma optimista.
class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;
  final CacheService cache;

  FeedRepositoryImpl({
    required this.remoteDataSource,
    required this.cache,
  });

  static const _feedKey = 'feed:first_page';

  @override
  Future<Either<Failure, List<PostEntity>>> getFeed({
    required int offset,
    required int limit,
  }) async {
    try {
      final posts = await remoteDataSource.getFeed(offset: offset, limit: limit);
      if (offset == 0) {
        await cache.writeJson(_feedKey, posts.map((p) => p.toJson()).toList());
      }
      return Right(posts.map((p) => p.toEntity()).toList());
    } catch (e) {
      if (offset == 0) {
        final cached = _cachedFeed();
        if (cached.isNotEmpty) return Right(cached);
      }
      return Left(ServerFailure(message: e.toString()));
    }
  }

  List<PostEntity> _cachedFeed() {
    final raw = cache.readJson(_feedKey);
    if (raw is! List) return const [];
    try {
      return raw
          .map((j) => PostModel.fromJson(Map<String, dynamic>.from(j as Map)).toEntity())
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<Either<Failure, Unit>> _run(Future<void> Function() action) async {
    try {
      await action();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getUserPosts({
    required String userId,
    required int offset,
    required int limit,
  }) async {
    try {
      final posts = await remoteDataSource.getUserPosts(userId: userId, offset: offset, limit: limit);
      return Right(posts.map((p) => p.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> likePost(String postId) =>
      _run(() => remoteDataSource.likePost(postId));

  @override
  Future<Either<Failure, Unit>> unlikePost(String postId) =>
      _run(() => remoteDataSource.unlikePost(postId));

  @override
  Future<Either<Failure, Unit>> bookmarkPost(String postId) =>
      _run(() => remoteDataSource.bookmarkPost(postId));

  @override
  Future<Either<Failure, Unit>> unbookmarkPost(String postId) =>
      _run(() => remoteDataSource.unbookmarkPost(postId));

  @override
  Future<Either<Failure, PostEntity>> getPostById(String postId) async {
    try {
      final post = await remoteDataSource.getPostById(postId);
      return Right(post.toEntity());
    } catch (e) {
      final cached = _cachedFeed().where((p) => p.id == postId);
      if (cached.isNotEmpty) return Right(cached.first);
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// 🗑️ **Borrar Post**
  @override
  Future<Either<Failure, Unit>> deletePost(String postId) async {
    try {
      await remoteDataSource.deletePost(postId);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// 💬 **Obtener Comentarios**
  @override
  Future<Either<Failure, List<CommentEntity>>> getComments({
    required String postId,
    required int offset,
    required int limit,
  }) async {
    try {
      final comments = await remoteDataSource.getComments(
        postId: postId,
        offset: offset,
        limit: limit,
      );
      return Right(comments.map((c) => c.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// ➕ **Agregar Comentario**
  @override
  Future<Either<Failure, CommentEntity>> addComment({
    required String postId,
    required String content,
  }) async {
    try {
      final comment = await remoteDataSource.addComment(
        postId: postId,
        content: content,
      );
      return Right(comment.toEntity());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> likeComment(String commentId) =>
      _run(() => remoteDataSource.likeComment(commentId));

  @override
  Future<Either<Failure, Unit>> unlikeComment(String commentId) =>
      _run(() => remoteDataSource.unlikeComment(commentId));

  /// 🗑️ **Borrar Comentario**
  @override
  Future<Either<Failure, Unit>> deleteComment(String commentId) async {
    try {
      await remoteDataSource.deleteComment(commentId);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
