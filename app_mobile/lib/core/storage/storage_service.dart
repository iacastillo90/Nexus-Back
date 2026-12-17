import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Proveedor del almacenamiento seguro (Keychain en iOS, Keystore en Android).
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService(const FlutterSecureStorage());
});

/// Guarda los tokens de sesión y otros datos sensibles cifrados en el dispositivo.
class StorageService {
  StorageService(this._storage);

  final FlutterSecureStorage _storage;

  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';

  Future<String?> getToken() => _storage.read(key: tokenKey);

  Future<String?> getRefreshToken() => _storage.read(key: refreshTokenKey);

  /// Guarda el par de tokens que devuelve el login, el registro o la renovación.
  Future<void> saveSession({required String token, String? refreshToken}) async {
    await _storage.write(key: tokenKey, value: token);
    if (refreshToken != null) {
      await _storage.write(key: refreshTokenKey, value: refreshToken);
    }
  }

  Future<void> saveToken(String token) => _storage.write(key: tokenKey, value: token);

  /// Borra los tokens de sesión.
  Future<void> clearSession() async {
    await _storage.delete(key: tokenKey);
    await _storage.delete(key: refreshTokenKey);
  }

  Future<void> save(String key, String value) => _storage.write(key: key, value: value);

  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> delete(String key) => _storage.delete(key: key);

  Future<void> deleteAll() => _storage.deleteAll();
}
