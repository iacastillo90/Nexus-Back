import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/storage_service.dart';

/// Preferencias del dispositivo que no dependen de la cuenta.
class DevicePrefs {
  DevicePrefs(this._storage);

  final StorageService _storage;

  static const _appLockKey = 'app_lock_enabled';
  static const _onboardingKey = 'onboarding_seen';

  /// Pedir huella o rostro al abrir Nexus con la sesión iniciada.
  Future<bool> appLockEnabled() async =>
      await _storage.read(_appLockKey) == 'true';

  Future<void> setAppLock(bool enabled) => enabled
      ? _storage.save(_appLockKey, 'true')
      : _storage.delete(_appLockKey);

  Future<bool> onboardingSeen() async =>
      await _storage.read(_onboardingKey) == 'true';

  Future<void> markOnboardingSeen() => _storage.save(_onboardingKey, 'true');
}

final devicePrefsProvider = Provider<DevicePrefs>(
  (ref) => DevicePrefs(ref.watch(storageServiceProvider)),
);

/// Estado del bloqueo con biometría, para el interruptor de ajustes.
final appLockEnabledProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(devicePrefsProvider).appLockEnabled(),
);
