import 'package:dio/dio.dart';
import '../../../../core/network/api_error.dart';
import '../../../feed/data/models/post_model.dart';

/// Post creation data source
class PostCreationDataSource {
  final Dio dio;

  PostCreationDataSource(this.dio);

  /// Create post
  Future<PostModel> createPost({
    required String content,
    List<String>? mediaUrls,
    String? mediaType,
    String? realityLayer,
    double? latitude,
    double? longitude,
    String? locationName,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await dio.post(
        '/posts',
        data: {
          'content': content,
          if (mediaUrls != null && mediaUrls.isNotEmpty) 'mediaUrls': mediaUrls,
          if (realityLayer != null) 'realityLayer': realityLayer,
          if (latitude != null && longitude != null)
            'location': {'lat': latitude, 'lng': longitude},
          if (locationName != null) 'locationName': locationName,
          if (metadata != null) 'arMetadata': metadata,
        },
      );

      return PostModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException error) => ApiException.fromDio(error);
}
