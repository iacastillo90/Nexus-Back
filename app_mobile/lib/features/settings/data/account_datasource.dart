import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_error.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/storage/storage_service.dart';

final accountDataSourceProvider = Provider<AccountDataSource>((ref) {
  return AccountDataSource(
    ref.watch(networkDioProvider),
    ref.watch(storageServiceProvider),
  );
});

/// Acciones sobre la cuenta: contraseña, sesiones y baja.
class AccountDataSource {
  AccountDataSource(this._dio, this._storage);

  final Dio _dio;
  final StorageService _storage;

  /// Cambia la contraseña. El servidor cierra todas las sesiones, también
  /// esta, así que se vuelve a entrar con la contraseña nueva para que el
  /// usuario no tenga que hacerlo.
  Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await _dio.post('/auth/change-password', data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      });
      final login = await _dio.post('/auth/login', data: {
        'email': email,
        'password': newPassword,
      });
      final body = login.data is Map && login.data['token'] == null
          ? login.data['data']
          : login.data;
      final token = body is Map ? body['token'] as String? : null;
      if (token != null) {
        await _storage.saveSession(
          token: token,
          refreshToken: body['refreshToken'] as String?,
        );
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Cierra la sesión en todos los dispositivos, este incluido.
  Future<void> logoutEverywhere() async {
    try {
      await _dio.post('/auth/logout-all');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Datos de la cuenta (nombre, usuario y correo) tal como están ahora.
  Future<Map<String, dynamic>> fetchAccount(String userId) async {
    try {
      final res = await _dio.get('/users/$userId');
      return Map<String, dynamic>.from(res.data as Map);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Cambia nombre, usuario o correo. El correo pide la contraseña actual,
  /// y el servidor manda un enlace para verificar el nuevo.
  Future<void> updateAccount(String userId, Map<String, Object?> changes) async {
    try {
      await _dio.put('/users/$userId', data: changes);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Pide otro correo de verificación. Devuelve el mensaje del servidor.
  Future<String> resendVerification() async {
    try {
      final res = await _dio.post('/auth/resend-verification');
      final data = res.data;
      return (data is Map ? data['message'] as String? : null) ??
          'Te enviamos un enlace nuevo a tu correo.';
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Da de baja la cuenta. El servidor la desactiva y cierra sus sesiones.
  Future<void> deleteAccount(String userId) async {
    try {
      await _dio.delete('/users/$userId');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
