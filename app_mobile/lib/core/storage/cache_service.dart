import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Proveedor del caché local. Se sobrescribe en `main` con la instancia ya abierta.
final cacheServiceProvider = Provider<CacheService>((ref) {
  throw UnimplementedError('cacheServiceProvider se inicializa en main()');
});

/// Caché simple de respuestas JSON, para mostrar el último contenido sin conexión.
///
/// Solo guarda datos que el servidor ya mostró al usuario (feed, conversaciones).
/// Nunca tokens ni contraseñas: esos van en [StorageService].
class CacheService {
  CacheService(this._prefs);

  final SharedPreferences _prefs;
  static const _prefix = 'cache:';

  static Future<CacheService> open() async =>
      CacheService(await SharedPreferences.getInstance());

  Future<void> writeJson(String key, Object? value) =>
      _prefs.setString('$_prefix$key', jsonEncode(value));

  /// Devuelve el valor guardado, o `null` si no hay o está dañado.
  dynamic readJson(String key) {
    final raw = _prefs.getString('$_prefix$key');
    if (raw == null) return null;
    try {
      return jsonDecode(raw);
    } on FormatException {
      return null;
    }
  }

  Future<void> remove(String key) => _prefs.remove('$_prefix$key');

  /// Borra todo el caché (al cerrar sesión).
  Future<void> clear() async {
    for (final key in _prefs.getKeys().where((k) => k.startsWith(_prefix))) {
      await _prefs.remove(key);
    }
  }
}
