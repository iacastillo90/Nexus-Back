import 'package:dio/dio.dart';

/// Error de la API con un mensaje que se puede mostrar al usuario.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  /// Convierte un error de Dio en un mensaje legible.
  ///
  /// La API responde los errores como `{ error, message, details }`.
  factory ApiException.fromDio(DioException e) {
    final status = e.response?.statusCode;
    final body = e.response?.data;
    if (body is Map && body['message'] is String) {
      return ApiException(body['message'] as String, statusCode: status);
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
