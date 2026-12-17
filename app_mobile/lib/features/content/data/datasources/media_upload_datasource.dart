import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../core/network/api_error.dart';
import '../../domain/entities/media_entity.dart';

/// Sube archivos a Cloudinary con una firma que da el backend.
///
/// La app nunca tiene las claves de Cloudinary: pide a `/media/signature`
/// unos parámetros firmados, válidos solo para la carpeta del usuario, y sube
/// el archivo directamente con ellos.
class MediaUploadDataSource {
  MediaUploadDataSource(this.dio, {Dio? uploadClient})
      : _upload = uploadClient ?? Dio();

  /// Cliente de la API (con sesión).
  final Dio dio;

  /// Cliente aparte para Cloudinary: no debe recibir el token de la API.
  final Dio _upload;

  Future<MediaEntity> uploadMedia({
    required String filePath,
    required String type,
    void Function(double)? onProgress,
  }) async {
    final kind = (type == 'video' || type == 'audio') ? type : 'image';
    try {
      final signed = await dio.post('/media/signature', data: {'kind': kind});
      final data = Map<String, dynamic>.from(signed.data as Map);
      final params = Map<String, dynamic>.from(data['params'] as Map);
      final maxBytes = data['maxBytes'] as int?;

      final file = File(filePath);
      if (maxBytes != null && await file.length() > maxBytes) {
        throw ApiException('El archivo supera el máximo de ${maxBytes ~/ (1024 * 1024)} MB.');
      }

      final form = FormData.fromMap({
        ...params.map((k, v) => MapEntry(k, v is List ? v.join(',') : v)),
        'file': await MultipartFile.fromFile(filePath, filename: file.uri.pathSegments.last),
      });

      final response = await _upload.post(
        data['uploadUrl'] as String,
        data: form,
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) onProgress(sent / total);
        },
      );
      final body = response.data as Map;

      return MediaEntity(
        url: body['secure_url'] as String,
        type: type,
        thumbnailUrl: type == 'video' ? body['thumbnail_url'] as String? : null,
        width: body['width'] as int?,
        height: body['height'] as int?,
        duration: (body['duration'] as num?)?.toInt(),
        size: body['bytes'] as int?,
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Borra un archivo propio (el backend comprueba que sea del usuario).
  Future<void> deleteMedia(String publicId, {String kind = 'image'}) async {
    try {
      await dio.delete('/media', data: {'publicId': publicId, 'kind': kind});
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
