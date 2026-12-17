// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ☁️ **Proveedor de DataSource (Profile)**

@ProviderFor(profileDataSource)
final profileDataSourceProvider = ProfileDataSourceProvider._();

/// ☁️ **Proveedor de DataSource (Profile)**

final class ProfileDataSourceProvider
    extends
        $FunctionalProvider<
          ProfileDataSource,
          ProfileDataSource,
          ProfileDataSource
        >
    with $Provider<ProfileDataSource> {
  /// ☁️ **Proveedor de DataSource (Profile)**
  ProfileDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileDataSourceHash();

  @$internal
  @override
  $ProviderElement<ProfileDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProfileDataSource create(Ref ref) {
    return profileDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileDataSource>(value),
    );
  }
}

String _$profileDataSourceHash() => r'6d64cfe422b3b16f19ee9fa6b4145dec410f3f62';

/// 🛡️ **Proveedor de Repositorio (Profile)**

@ProviderFor(profileRepository)
final profileRepositoryProvider = ProfileRepositoryProvider._();

/// 🛡️ **Proveedor de Repositorio (Profile)**

final class ProfileRepositoryProvider
    extends
        $FunctionalProvider<
          ProfileRepository,
          ProfileRepository,
          ProfileRepository
        >
    with $Provider<ProfileRepository> {
  /// 🛡️ **Proveedor de Repositorio (Profile)**
  ProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProfileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProfileRepository create(Ref ref) {
    return profileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileRepository>(value),
    );
  }
}

String _$profileRepositoryHash() => r'0cf386f946c7c78e4d51b0129fccf48acadc72cb';

/// 👤 **Controlador del Perfil Actual**
///
/// Gestiona el estado del perfil del usuario logueado.
/// Permite editar datos y ver estadísticas propias.

@ProviderFor(CurrentProfile)
final currentProfileProvider = CurrentProfileProvider._();

/// 👤 **Controlador del Perfil Actual**
///
/// Gestiona el estado del perfil del usuario logueado.
/// Permite editar datos y ver estadísticas propias.
final class CurrentProfileProvider
    extends $AsyncNotifierProvider<CurrentProfile, ProfileEntity> {
  /// 👤 **Controlador del Perfil Actual**
  ///
  /// Gestiona el estado del perfil del usuario logueado.
  /// Permite editar datos y ver estadísticas propias.
  CurrentProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentProfileHash();

  @$internal
  @override
  CurrentProfile create() => CurrentProfile();
}

String _$currentProfileHash() => r'5a4b00434fc5e316b06d0f5bf3864f794d41a8e2';

/// 👤 **Controlador del Perfil Actual**
///
/// Gestiona el estado del perfil del usuario logueado.
/// Permite editar datos y ver estadísticas propias.

abstract class _$CurrentProfile extends $AsyncNotifier<ProfileEntity> {
  FutureOr<ProfileEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ProfileEntity>, ProfileEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ProfileEntity>, ProfileEntity>,
              AsyncValue<ProfileEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 👥 **Controlador de Perfil de Usuario**
///
/// Gestiona la vista del perfil de OTRO usuario.
/// Permite seguir/dejar de seguir.
///
/// **Argumentos:**
/// - [userId]: ID del usuario a visualizar.

@ProviderFor(UserProfile)
final userProfileProvider = UserProfileFamily._();

/// 👥 **Controlador de Perfil de Usuario**
///
/// Gestiona la vista del perfil de OTRO usuario.
/// Permite seguir/dejar de seguir.
///
/// **Argumentos:**
/// - [userId]: ID del usuario a visualizar.
final class UserProfileProvider
    extends $AsyncNotifierProvider<UserProfile, ProfileEntity> {
  /// 👥 **Controlador de Perfil de Usuario**
  ///
  /// Gestiona la vista del perfil de OTRO usuario.
  /// Permite seguir/dejar de seguir.
  ///
  /// **Argumentos:**
  /// - [userId]: ID del usuario a visualizar.
  UserProfileProvider._({
    required UserProfileFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userProfileProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userProfileHash();

  @override
  String toString() {
    return r'userProfileProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserProfile create() => UserProfile();

  @override
  bool operator ==(Object other) {
    return other is UserProfileProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userProfileHash() => r'ab196adb7d097ec7b20f259ea4f2c722c2d73a42';

/// 👥 **Controlador de Perfil de Usuario**
///
/// Gestiona la vista del perfil de OTRO usuario.
/// Permite seguir/dejar de seguir.
///
/// **Argumentos:**
/// - [userId]: ID del usuario a visualizar.

final class UserProfileFamily extends $Family
    with
        $ClassFamilyOverride<
          UserProfile,
          AsyncValue<ProfileEntity>,
          ProfileEntity,
          FutureOr<ProfileEntity>,
          String
        > {
  UserProfileFamily._()
    : super(
        retry: null,
        name: r'userProfileProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 👥 **Controlador de Perfil de Usuario**
  ///
  /// Gestiona la vista del perfil de OTRO usuario.
  /// Permite seguir/dejar de seguir.
  ///
  /// **Argumentos:**
  /// - [userId]: ID del usuario a visualizar.

  UserProfileProvider call(String userId) =>
      UserProfileProvider._(argument: userId, from: this);

  @override
  String toString() => r'userProfileProvider';
}

/// 👥 **Controlador de Perfil de Usuario**
///
/// Gestiona la vista del perfil de OTRO usuario.
/// Permite seguir/dejar de seguir.
///
/// **Argumentos:**
/// - [userId]: ID del usuario a visualizar.

abstract class _$UserProfile extends $AsyncNotifier<ProfileEntity> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  FutureOr<ProfileEntity> build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ProfileEntity>, ProfileEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ProfileEntity>, ProfileEntity>,
              AsyncValue<ProfileEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
