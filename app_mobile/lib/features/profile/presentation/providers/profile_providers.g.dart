// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(profileDataSource)
final profileDataSourceProvider = ProfileDataSourceProvider._();

final class ProfileDataSourceProvider
    extends
        $FunctionalProvider<
          ProfileDataSource,
          ProfileDataSource,
          ProfileDataSource
        >
    with $Provider<ProfileDataSource> {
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

@ProviderFor(profileRepository)
final profileRepositoryProvider = ProfileRepositoryProvider._();

final class ProfileRepositoryProvider
    extends
        $FunctionalProvider<
          ProfileRepository,
          ProfileRepository,
          ProfileRepository
        >
    with $Provider<ProfileRepository> {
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

/// Perfil de la persona que usa la app.

@ProviderFor(CurrentProfile)
final currentProfileProvider = CurrentProfileProvider._();

/// Perfil de la persona que usa la app.
final class CurrentProfileProvider
    extends $AsyncNotifierProvider<CurrentProfile, ProfileEntity> {
  /// Perfil de la persona que usa la app.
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

String _$currentProfileHash() => r'1e4a5389ab60f9d95780a35202f0f9b2f7b78eca';

/// Perfil de la persona que usa la app.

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

/// Perfil de otra persona, con seguir y dejar de seguir.

@ProviderFor(UserProfile)
final userProfileProvider = UserProfileFamily._();

/// Perfil de otra persona, con seguir y dejar de seguir.
final class UserProfileProvider
    extends $AsyncNotifierProvider<UserProfile, ProfileEntity> {
  /// Perfil de otra persona, con seguir y dejar de seguir.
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

String _$userProfileHash() => r'87594d57cf56fdd99958c94ea09eab71161c3649';

/// Perfil de otra persona, con seguir y dejar de seguir.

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

  /// Perfil de otra persona, con seguir y dejar de seguir.

  UserProfileProvider call(String userId) =>
      UserProfileProvider._(argument: userId, from: this);

  @override
  String toString() => r'userProfileProvider';
}

/// Perfil de otra persona, con seguir y dejar de seguir.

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

/// Detalle del karma de una persona.

@ProviderFor(karmaDetails)
final karmaDetailsProvider = KarmaDetailsFamily._();

/// Detalle del karma de una persona.

final class KarmaDetailsProvider
    extends
        $FunctionalProvider<
          AsyncValue<KarmaEntity>,
          KarmaEntity,
          FutureOr<KarmaEntity>
        >
    with $FutureModifier<KarmaEntity>, $FutureProvider<KarmaEntity> {
  /// Detalle del karma de una persona.
  KarmaDetailsProvider._({
    required KarmaDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'karmaDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$karmaDetailsHash();

  @override
  String toString() {
    return r'karmaDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<KarmaEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<KarmaEntity> create(Ref ref) {
    final argument = this.argument as String;
    return karmaDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is KarmaDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$karmaDetailsHash() => r'00e1573c9f8389f6d52ea3b6ba47b1f6551722d8';

/// Detalle del karma de una persona.

final class KarmaDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<KarmaEntity>, String> {
  KarmaDetailsFamily._()
    : super(
        retry: null,
        name: r'karmaDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Detalle del karma de una persona.

  KarmaDetailsProvider call(String userId) =>
      KarmaDetailsProvider._(argument: userId, from: this);

  @override
  String toString() => r'karmaDetailsProvider';
}
