// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 🌐 **Proveedor de Dio (Cliente HTTP)**
///
/// Expone la instancia configurada globalmente en el Core.

@ProviderFor(dio)
final dioProvider = DioProvider._();

/// 🌐 **Proveedor de Dio (Cliente HTTP)**
///
/// Expone la instancia configurada globalmente en el Core.

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// 🌐 **Proveedor de Dio (Cliente HTTP)**
  ///
  /// Expone la instancia configurada globalmente en el Core.
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'f72f4df8fff61255314407afc179e88d61c551cc';

/// 👆 **Proveedor de Autenticación Local**
///
/// Instancia para acceder al hardware biométrico.

@ProviderFor(localAuth)
final localAuthProvider = LocalAuthProvider._();

/// 👆 **Proveedor de Autenticación Local**
///
/// Instancia para acceder al hardware biométrico.

final class LocalAuthProvider
    extends
        $FunctionalProvider<
          LocalAuthentication,
          LocalAuthentication,
          LocalAuthentication
        >
    with $Provider<LocalAuthentication> {
  /// 👆 **Proveedor de Autenticación Local**
  ///
  /// Instancia para acceder al hardware biométrico.
  LocalAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localAuthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localAuthHash();

  @$internal
  @override
  $ProviderElement<LocalAuthentication> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocalAuthentication create(Ref ref) {
    return localAuth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalAuthentication value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalAuthentication>(value),
    );
  }
}

String _$localAuthHash() => r'd03f308b669c511807293a154ac98ce03f37f1c2';

/// 💾 **Proveedor de DataSource Local**

@ProviderFor(authLocalDataSource)
final authLocalDataSourceProvider = AuthLocalDataSourceProvider._();

/// 💾 **Proveedor de DataSource Local**

final class AuthLocalDataSourceProvider
    extends
        $FunctionalProvider<
          AuthLocalDataSource,
          AuthLocalDataSource,
          AuthLocalDataSource
        >
    with $Provider<AuthLocalDataSource> {
  /// 💾 **Proveedor de DataSource Local**
  AuthLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuthLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthLocalDataSource create(Ref ref) {
    return authLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthLocalDataSource>(value),
    );
  }
}

String _$authLocalDataSourceHash() =>
    r'ad69e42284ef96b62652acfb496c30dc659d6766';

/// ☁️ **Proveedor de DataSource Remoto**

@ProviderFor(authRemoteDataSource)
final authRemoteDataSourceProvider = AuthRemoteDataSourceProvider._();

/// ☁️ **Proveedor de DataSource Remoto**

final class AuthRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AuthRemoteDataSource,
          AuthRemoteDataSource,
          AuthRemoteDataSource
        >
    with $Provider<AuthRemoteDataSource> {
  /// ☁️ **Proveedor de DataSource Remoto**
  AuthRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuthRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthRemoteDataSource create(Ref ref) {
    return authRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRemoteDataSource>(value),
    );
  }
}

String _$authRemoteDataSourceHash() =>
    r'111774415636cd6b737e8306457009f807e27324';

/// 🛡️ **Proveedor de Repositorio de Auth**
///
/// Inyecta las dependencias necesarias para la implementación del repositorio.

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

/// 🛡️ **Proveedor de Repositorio de Auth**
///
/// Inyecta las dependencias necesarias para la implementación del repositorio.

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  /// 🛡️ **Proveedor de Repositorio de Auth**
  ///
  /// Inyecta las dependencias necesarias para la implementación del repositorio.
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'cc48dc6f912d1384c31c9287036f3318a57a8f2a';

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

@ProviderFor(AuthController)
final authControllerProvider = AuthControllerProvider._();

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
final class AuthControllerProvider
    extends $AsyncNotifierProvider<AuthController, UserEntity?> {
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
  AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();
}

String _$authControllerHash() => r'acfab48a169bdfe41904ba75ec3f81cb63203e6a';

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

abstract class _$AuthController extends $AsyncNotifier<UserEntity?> {
  FutureOr<UserEntity?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<UserEntity?>, UserEntity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<UserEntity?>, UserEntity?>,
              AsyncValue<UserEntity?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 👤 **Proveedor del Usuario Actual**
///
/// Acceso directo al usuario autenticado (si existe).

@ProviderFor(currentUser)
final currentUserProvider = CurrentUserProvider._();

/// 👤 **Proveedor del Usuario Actual**
///
/// Acceso directo al usuario autenticado (si existe).

final class CurrentUserProvider
    extends $FunctionalProvider<UserEntity?, UserEntity?, UserEntity?>
    with $Provider<UserEntity?> {
  /// 👤 **Proveedor del Usuario Actual**
  ///
  /// Acceso directo al usuario autenticado (si existe).
  CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  $ProviderElement<UserEntity?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserEntity? create(Ref ref) {
    return currentUser(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserEntity? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserEntity?>(value),
    );
  }
}

String _$currentUserHash() => r'adf3d1f013caf4bfa1ef0bebcddadeb3ec2da835';
