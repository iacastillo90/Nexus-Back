import 'package:dio/dio.dart';

/// Error de la API con un mensaje que se puede mostrar al usuario.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.code});

  final String message;
  final int? statusCode;

  /// Código estable del servidor, por ejemplo `PREMIUM_REQUIRED`.
  final String? code;

  /// La función necesita Nexus Premium o se acabó la cuota del día.
  bool get needsPremium => code == 'PREMIUM_REQUIRED' || code == 'DAILY_LIMIT';

  /// Convierte un error de Dio en un mensaje legible.
  ///
  /// La API responde los errores como `{ error, message, details }`.
  factory ApiException.fromDio(DioException e) {
    final status = e.response?.statusCode;
    final body = e.response?.data;
    if (body is Map && body['message'] is String) {
      return ApiException(
        body['message'] as String,
        statusCode: status,
        code: body['code'] is String ? body['code'] as String : null,
      );
    }
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('El servidor tardó demasiado en responder.', statusCode: status);
      case DioExceptionType.connectionError:
        return const ApiException('Sin conexión a internet.');
      default:
        return ApiException(
          status == null ? 'No se pudo completar la acción.' : 'Error del servidor ($status).',
          statusCode: status,
        );
    }
  }

  @override
  String toString() => message;
}
