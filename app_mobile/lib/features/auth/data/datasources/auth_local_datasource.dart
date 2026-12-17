import '../../../../core/storage/storage_service.dart';

/// Tokens de sesión guardados en el almacenamiento seguro del dispositivo.
class AuthLocalDataSource {
  AuthLocalDataSource(this._storage);

  final StorageService _storage;

  Future<void> saveSession({required String token, String? refreshToken}) =>
      _storage.saveSession(token: token, refreshToken: refreshToken);

  Future<String?> getToken() => _storage.getToken();

  Future<String?> getRefreshToken() => _storage.getRefreshToken();

  Future<void> clearAuthData() => _storage.clearSession();
}
