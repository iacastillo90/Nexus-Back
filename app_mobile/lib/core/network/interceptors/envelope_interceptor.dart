import 'package:dio/dio.dart';

/// Quita el sobre `{ success, data, meta }` que usa la API.
///
/// Después de este interceptor `response.data` es directamente el contenido,
/// y la paginación queda en `response.extra['meta']`. Las respuestas sin sobre
/// (las de `/auth`) pasan sin cambios.
class EnvelopeInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    response.data = unwrap(response);
    handler.next(response);
  }

  /// Devuelve el contenido de la respuesta y guarda `meta` en `extra`.
  static dynamic unwrap(Response response) {
    final body = response.data;
    if (body is Map && body['success'] == true && body.containsKey('data')) {
      if (body['meta'] != null) response.extra['meta'] = body['meta'];
      return body['data'];
    }
    return body;
  }
}
