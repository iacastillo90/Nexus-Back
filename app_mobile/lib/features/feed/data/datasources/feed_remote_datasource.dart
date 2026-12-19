import 'package:dio/dio.dart';
import '../../../../core/network/api_error.dart';
import '../models/post_model.dart';
import '../models/comment_model.dart';

/// ☁️ **Fuente de Datos Remota del Feed**
///
/// Gestiona la comunicación HTTP con el backend para Posts y Comentarios.
///
/// **Responsabilidades:**
/// - Obtener Feed paginado.
/// - CRUD de Posts (Crear, Leer, Borrar).
/// - Interacciones (Like, Bookmark).
/// - Gestión de Comentarios.
///
/// **Referencias:**
/// - Backend: `src/routes/post.routes.js`
class FeedRemoteDataSource {
  final Dio dio;

  FeedRemoteDataSource(this.dio);

  /// Publicaciones de una persona, de la más nueva a la más vieja.
  Future<List<PostModel>> getUserPosts({
    required String userId,
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await dio.get(
        '/users/$userId/posts',
        queryParameters: {'offset': offset, 'limit': limit},
      );
      final data = response.data;
      final list = data is List ? data : (data is Map ? data['data'] ?? data['posts'] : null);
      if (list is! List) return [];
      return list.map((json) => PostModel.fromJson(Map<String, dynamic>.from(json))).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Una página de publicaciones de cualquier lista del servidor
  /// (guardadas, "para ti"...), con el mismo formato que el feed.
  Future<List<PostModel>> getPostList({
    required String path,
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await dio.get(
        path,
        queryParameters: {'offset': offset, 'limit': limit},
      );
      final data = response.data;
      final list = data is List ? data : (data is Map ? data['data'] : null);
      if (list is! List) return [];
      return list.map((json) => PostModel.fromJson(Map<String, dynamic>.from(json))).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 📰 **Obtener Feed**
  ///
  /// Recupera una lista paginada de posts.
  ///
  /// **Parámetros:**
  /// - [offset]: Desplazamiento (paginación).
  /// - [limit]: Cantidad máxima de items.
  Future<List<PostModel>> getFeed({
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await dio.get(
        '/posts/feed',
        queryParameters: {
          'offset': offset,
          'limit': limit,
        },
      );

      // Handle different response structures
      dynamic responseData = response.data;
      
      // If response.data is a Map, try to extract the posts array
      if (responseData is Map<String, dynamic>) {
        responseData = responseData['data'] ?? responseData['posts'] ?? responseData;
      }
      
      // Ensure we have a List
      if (responseData is! List) {
        throw Exception('Invalid feed response format: expected List, got ${responseData.runtimeType}');
      }
      
      final List<dynamic> postsJson = responseData;
      return postsJson.map((json) => PostModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// ❤️ **Dar Like a Post**
  Future<void> likePost(String postId) async {
    try {
      await dio.post('/posts/$postId/like');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 💔 **Quitar Like a Post**
  Future<void> unlikePost(String postId) async {
    try {
      await dio.delete('/posts/$postId/like');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 🔖 **Guardar Post (Bookmark)**
  Future<void> bookmarkPost(String postId) async {
    try {
      await dio.post('/posts/$postId/bookmark');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 🗑️ **Quitar Bookmark**
  Future<void> unbookmarkPost(String postId) async {
    try {
      await dio.delete('/posts/$postId/bookmark');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 🔍 **Obtener Post por ID**
  Future<PostModel> getPostById(String postId) async {
    try {
      final response = await dio.get('/posts/$postId');
      return PostModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 🗑️ **Borrar Post**
  Future<void> deletePost(String postId) async {
    try {
      await dio.delete('/posts/$postId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 💬 **Obtener Comentarios**
  Future<List<CommentModel>> getComments({
    required String postId,
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await dio.get(
        '/posts/$postId/comments',
        queryParameters: {
          'offset': offset,
          'limit': limit,
        },
      );

      final List<dynamic> commentsJson =
          response.data['comments'] ?? response.data;
      return commentsJson.map((json) => CommentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// ➕ **Agregar Comentario**
  Future<CommentModel> addComment({
    required String postId,
    required String content,
  }) async {
    try {
      final response = await dio.post(
        '/posts/$postId/comments',
        data: {'content': content},
      );

      return CommentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// ❤️ **Dar Like a Comentario**
  Future<void> likeComment(String commentId) async {
    try {
      await dio.post('/comments/$commentId/like');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 💔 **Quitar Like a Comentario**
  Future<void> unlikeComment(String commentId) async {
    try {
      await dio.delete('/comments/$commentId/like');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// 🗑️ **Borrar Comentario**
  Future<void> deleteComment(String commentId) async {
    try {
      await dio.delete('/comments/$commentId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException error) => ApiException.fromDio(error);
}
