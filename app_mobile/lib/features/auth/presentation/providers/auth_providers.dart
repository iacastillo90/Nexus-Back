import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import 'package:local_auth/local_auth.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_provider.dart';
import '../../../../core/storage/cache_service.dart';
import '../../../../core/storage/storage_service.dart';
import '../../../monetization/services/revenuecat_service.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';

part 'auth_providers.g.dart';

/// 🌐 **Proveedor de Dio (Cliente HTTP)**
///
/// Expone la instancia configurada globalmente en el Core.
@riverpod
Dio dio(Ref ref) {
  return ref.watch(networkDioProvider);
}

/// 👆 **Proveedor de Autenticación Local**
///
/// Instancia para acceder al hardware biométrico.
@riverpod
LocalAuthentication localAuth(Ref ref) {
  return LocalAuthentication();
}

/// 💾 **Proveedor de DataSource Local**
@riverpod
AuthLocalDataSource authLocalDataSource(Ref ref) {
  return AuthLocalDataSource(ref.watch(storageServiceProvider));
}

/// ☁️ **Proveedor de DataSource Remoto**
@riverpod
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSource(ref.watch(dioProvider));
}

/// 🛡️ **Proveedor de Repositorio de Auth**
///
/// Inyecta las dependencias necesarias para la implementación del repositorio.
@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    localDataSource: ref.watch(authLocalDataSourceProvider),
    localAuth: ref.watch(localAuthProvider),
  );
}

/// 🧠 **Controlador de Autenticación (StateNotifier)**
///
/// Gestiona el estado global de la sesión del usuario.
/// Mantiene el objeto [UserEntity] si hay sesión activa, o `null` si no.
///
/// **Responsabilidades:**
/// - Verificar sesión al inicio (Hydration).
/// - Ejecutar Login/Registro y actualizar estado.
/// - Manejar Logout y limpieza de estado.
/// - Exponer métodos para biometría.
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  /// 🏗️ **Construcción Inicial (Hydration)**
  ///
  /// 1. Busca token en almacenamiento seguro.
  /// 2. Si existe, valida contra el backend (/me).
  /// 3. Si es válido, retorna el usuario. Si no, limpia todo.
  @override
  Future<UserEntity?> build() async {
    // Si la sesión caduca y no se puede renovar, se vuelve al login.
    ref.listen(sessionExpiredProvider, (_, _) => _endSession());

    final token = await ref.read(authLocalDataSourceProvider).getToken();

    if (token == null) {
      return null;
    }

    // Try to get current user
    final result = await ref.read(authRepositoryProvider).getCurrentUser();

    return result.fold(
      // Sin conexión se entra con el último usuario guardado. Si el servidor
      // rechazó la sesión, la renovación fallida ya la borró.
      (failure) => failure is NetworkFailure ? _cachedUser() : null,
      (user) {
        _remember(user);
        return user;
      },
    );
  }

  static const _userCacheKey = 'auth:user';

  /// Guarda el usuario para abrir la app sin conexión y asocia sus compras
  /// de la tienda en RevenueCat.
  void _remember(UserEntity user) {
    ref.read(cacheServiceProvider).writeJson(_userCacheKey, UserModel.fromEntity(user).toJson());
    RevenueCatService().logIn(user.id);
  }

  UserEntity? _cachedUser() {
    final raw = ref.read(cacheServiceProvider).readJson(_userCacheKey);
    if (raw is! Map) return null;
    try {
      return UserModel.fromJson(Map<String, dynamic>.from(raw)).toEntity();
    } catch (_) {
      return null;
    }
  }

  Future<void> _endSession() async {
    await ref.read(cacheServiceProvider).clear();
    await RevenueCatService().logOut();
    state = const AsyncData(null);
  }

  /// 🔑 **Iniciar Sesión**
  ///
  /// Actualiza el estado a [AsyncLoading] mientras procesa.
  /// Si falla, lanza excepción para que la UI muestre error.
  Future<void> login(String email, String password) async {
    state = const AsyncLoading();

    final result = await ref.read(authRepositoryProvider).login(
          email: email,
          password: password,
        );

    state = await AsyncValue.guard(() async {
      return result.fold(
        (failure) => throw Exception(failure.message),
        (authResponse) {
          _remember(authResponse.user);
          return authResponse.user;
        },
      );
    });
  }

  /// 📝 **Registrar Nuevo Usuario**
  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();

    // El backend abre la sesión al registrar: se entra directo.
    final result = await ref.read(authRepositoryProvider).register(
          username: username,
          email: email,
          password: password,
        );
    
    result.fold(
      (failure) => state = AsyncError(failure.message, StackTrace.current),
      (authResponse) {
        _remember(authResponse.user);
        state = AsyncData(authResponse.user);
      },
    );
  }

  /// 🚪 **Cerrar Sesión**
  ///
  /// Limpia el estado y el almacenamiento local.
  /// Vuelve a pedir el usuario al servidor (por ejemplo, tras una compra).
  Future<UserEntity?> refreshUser() async {
    final result = await ref.read(authRepositoryProvider).getCurrentUser();
    return result.fold((_) => state.value, (user) {
      _remember(user);
      state = AsyncData(user);
      return user;
    });
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    await _endSession();
  }

  /// 👆 **Verificar Biometría**
  Future<bool> verifyBiometric() async {
    final result = await ref.read(authRepositoryProvider).verifyBiometric();
    return result.fold(
      (failure) => false,
      (success) => success,
    );
  }

  /// 📱 **Disponibilidad Biométrica**
  Future<bool> isBiometricAvailable() async {
    final result =
        await ref.read(authRepositoryProvider).isBiometricAvailable();
    return result.fold(
      (failure) => false,
      (available) => available,
    );
  }
}

/// 👤 **Proveedor del Usuario Actual**
///
/// Acceso directo al usuario autenticado (si existe).
@riverpod
UserEntity? currentUser(Ref ref) {
  return ref.watch(authControllerProvider).value;
}
