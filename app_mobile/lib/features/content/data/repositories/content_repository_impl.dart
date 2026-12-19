import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../feed/domain/entities/post_entity.dart';
import '../../domain/entities/media_entity.dart';
import '../../domain/entities/create_post_request.dart';
import '../../domain/repositories/content_repository.dart';
import '../datasources/media_upload_datasource.dart';
import '../datasources/post_creation_datasource.dart';

/// Implementation of ContentRepository
class ContentRepositoryImpl implements ContentRepository {
  final MediaUploadDataSource mediaUploadDataSource;
  final PostCreationDataSource postCreationDataSource;

  ContentRepositoryImpl({
    required this.mediaUploadDataSource,
    required this.postCreationDataSource,
  });

  @override
  Future<Either<Failure, MediaEntity>> uploadMedia({
    required String filePath,
    required String type,
    Function(double)? onProgress,
  }) async {
    try {
      final media = await mediaUploadDataSource.uploadMedia(
        filePath: filePath,
        type: type,
        onProgress: onProgress,
      );
      return Right(media);
    } on Exception catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> createPost(
      CreatePostRequest request) async {
    try {
      final post = await postCreationDataSource.createPost(
        content: request.content,
        mediaUrls: request.mediaUrls,
        mediaType: request.mediaType,
        realityLayer: request.realityLayer,
        visibility: request.visibility,
        latitude: request.latitude,
        longitude: request.longitude,
        locationName: request.locationName,
        metadata: request.metadata,
      );
      return Right(post.toEntity());
    } on Exception catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteMedia(String url) async {
    try {
      // https://res.cloudinary.com/<cloud>/<image|video>/upload/v123/<public_id>.<ext>
      final segments = Uri.parse(url).pathSegments;
      final upload = segments.indexOf('upload');
      if (upload > 0 && upload + 1 < segments.length) {
        var rest = segments.sublist(upload + 1);
        if (rest.isNotEmpty && RegExp(r'^v\d+$').hasMatch(rest.first)) rest = rest.sublist(1);
        final path = rest.join('/');
        final dot = path.lastIndexOf('.');
        final publicId = dot > 0 ? path.substring(0, dot) : path;
        final kind = path.contains('/audio/')
            ? 'audio'
            : segments[upload - 1] == 'video'
                ? 'video'
                : 'image';
        await mediaUploadDataSource.deleteMedia(publicId, kind: kind);
      }
      return const Right(unit);
    } on Exception catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
