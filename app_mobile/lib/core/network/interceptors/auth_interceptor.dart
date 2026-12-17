import 'package:dio/dio.dart';
import '../../constants/api_constants.dart';
import '../../storage/storage_service.dart';

/// Añade el token a cada petición y lo renueva cuando caduca.
///
/// Si la API responde 401, pide un token nuevo a `/auth/refresh` (el backend
/// rota el refresh token en cada uso) y repite la petición una vez. Las
/// peticiones que fallan a la vez esperan en cola, así se renueva una sola vez.
/// Si la renovación es rechazada, borra la sesión y avisa con [onSessionExpired].
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required StorageService storage,
    required Dio refreshClient,
    required void Function() onSessionExpired,
  })  : _storage = storage,
        _refreshClient = refreshClient,
        _onSessionExpired = onSessionExpired;

  final StorageService _storage;

  /// Cliente sin este interceptor, para renovar y repetir sin bucles.
  final Dio _refreshClient;
  final void Function() _onSessionExpired;

  static const _retriedKey = 'auth_retried';
  static const _publicPaths = {
    ApiConstants.login,
    ApiConstants.register,
    ApiConstants.refresh,
    ApiConstants.logout,
  };

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_publicPaths.contains(options.path)) {
      final token = await _storage.getToken();
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final options = err.requestOptions;
    final canRetry = err.response?.statusCode == 401 &&
        !_publicPaths.contains(options.path) &&
        options.extra[_retriedKey] != true;
    if (!canRetry) return handler.next(err);

    final refreshToken = await _storage.getRefreshToken();
    if (refreshToken == null) return handler.next(err);

    try {
      // Otra petición en cola pudo renovar ya el token: entonces basta repetir.
      final current = await _storage.getToken();
      final used = options.headers['Authorization'];
      final token = (current != null && used != 'Bearer $current')
          ? current
          : await _refresh(refreshToken);

      final retry = options.copyWith(
        headers: {...options.headers, 'Authorization': 'Bearer $token'},
        extra: {...options.extra, _retriedKey: true},
      );
      handler.resolve(await _refreshClient.fetch(retry));
    } on DioException catch (e) {
      if (e.requestOptions.path == ApiConstants.refresh) {
        final status = e.response?.statusCode;
        if (status == 401 || status == 400 || status == 403) {
          await _storage.clearSession();
          _onSessionExpired();
        }
        return handler.next(err);
      }
      handler.next(e);
    }
  }

  Future<String> _refresh(String refreshToken) async {
    final response = await _refreshClient.post(
      ApiConstants.refresh,
      data: {'refreshToken': refreshToken},
    );
    final data = response.data as Map;
    final token = data['token'] as String;
    await _storage.saveSession(
      token: token,
      refreshToken: data['refreshToken'] as String?,
    );
    return token;
  }
}
