import 'package:dio/dio.dart';
import '../../../../core/network/api_error.dart';
import '../models/verification_result_model.dart';
import '../../domain/entities/verification_result_entity.dart';

/// Verificación de contenido (ADN). Las rutas son públicas.
class VerifyDataSource {
  final Dio dio;

  VerifyDataSource(this.dio);

  /// Verifica lo que leyó el escáner (el ADN o un enlace que lo lleve).
  Future<VerificationResultEntity> verifyByQR(String qrData) =>
      _verify(() => dio.post('/verify/qr', data: {'qrData': qrData}));

  /// Verifica por ADN o por id de publicación.
  Future<VerificationResultEntity> verifyById(String ref) =>
      _verify(() => dio.get('/verify/${Uri.encodeComponent(ref)}'));

  Future<VerificationResultEntity> _verify(
      Future<Response<dynamic>> Function() call) async {
    try {
      final response = await call();
      return _parse(response.data);
    } on DioException catch (e) {
      // El servidor responde 404 con el mismo formato cuando no lo encuentra:
      // eso es un resultado "no encontrado", no un error.
      if (e.response?.statusCode == 404) {
        final body = e.response?.data;
        final payload =
            body is Map && body['data'] is Map ? body['data'] : body;
        if (payload is Map && payload['status'] != null) {
          return _parse(payload);
        }
      }
      throw ApiException.fromDio(e);
    }
  }

  VerificationResultEntity _parse(dynamic data) =>
      VerificationResultModel.fromJson(Map<String, dynamic>.from(data as Map))
          .toEntity();
}
