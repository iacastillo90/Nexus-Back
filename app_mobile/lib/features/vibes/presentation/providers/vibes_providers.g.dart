// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vibes_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Vibes remote datasource provider

@ProviderFor(vibesRemoteDataSource)
final vibesRemoteDataSourceProvider = VibesRemoteDataSourceProvider._();

/// Vibes remote datasource provider

final class VibesRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          VibesRemoteDataSource,
          VibesRemoteDataSource,
          VibesRemoteDataSource
        >
    with $Provider<VibesRemoteDataSource> {
  /// Vibes remote datasource provider
  VibesRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vibesRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vibesRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<VibesRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VibesRemoteDataSource create(Ref ref) {
    return vibesRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VibesRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VibesRemoteDataSource>(value),
    );
  }
}

String _$vibesRemoteDataSourceHash() =>
    r'022a837f72df02033332381a90c7366dd0b75247';

/// Vibes repository provider

@ProviderFor(vibesRepository)
final vibesRepositoryProvider = VibesRepositoryProvider._();

/// Vibes repository provider

final class VibesRepositoryProvider
    extends
        $FunctionalProvider<VibesRepository, VibesRepository, VibesRepository>
    with $Provider<VibesRepository> {
  /// Vibes repository provider
  VibesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vibesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vibesRepositoryHash();

  @$internal
  @override
  $ProviderElement<VibesRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VibesRepository create(Ref ref) {
    return vibesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VibesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VibesRepository>(value),
    );
  }
}

String _$vibesRepositoryHash() => r'3146b89265d19f303bbf372f1dd2cc9ab8d42453';

/// User vibes provider

@ProviderFor(UserVibes)
final userVibesProvider = UserVibesFamily._();

/// User vibes provider
final class UserVibesProvider
    extends $AsyncNotifierProvider<UserVibes, VibesEntity> {
  /// User vibes provider
  UserVibesProvider._({
    required UserVibesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userVibesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userVibesHash();

  @override
  String toString() {
    return r'userVibesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserVibes create() => UserVibes();

  @override
  bool operator ==(Object other) {
    return other is UserVibesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userVibesHash() => r'ebd8cd1ac4f22ee5faae293dbe06e0181b40c35b';

/// User vibes provider

final class UserVibesFamily extends $Family
    with
        $ClassFamilyOverride<
          UserVibes,
          AsyncValue<VibesEntity>,
          VibesEntity,
          FutureOr<VibesEntity>,
          String
        > {
  UserVibesFamily._()
    : super(
        retry: null,
        name: r'userVibesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// User vibes provider

  UserVibesProvider call(String userId) =>
      UserVibesProvider._(argument: userId, from: this);

  @override
  String toString() => r'userVibesProvider';
}

/// User vibes provider

abstract class _$UserVibes extends $AsyncNotifier<VibesEntity> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  FutureOr<VibesEntity> build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<VibesEntity>, VibesEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VibesEntity>, VibesEntity>,
              AsyncValue<VibesEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Community pulse provider

@ProviderFor(CommunityPulse)
final communityPulseProvider = CommunityPulseProvider._();

/// Community pulse provider
final class CommunityPulseProvider
    extends $AsyncNotifierProvider<CommunityPulse, Map<String, double>> {
  /// Community pulse provider
  CommunityPulseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityPulseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityPulseHash();

  @$internal
  @override
  CommunityPulse create() => CommunityPulse();
}

String _$communityPulseHash() => r'09759956f57fa016cd0fc4021d87acbd825fbd01';

/// Community pulse provider

abstract class _$CommunityPulse extends $AsyncNotifier<Map<String, double>> {
  FutureOr<Map<String, double>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<Map<String, double>>, Map<String, double>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Map<String, double>>, Map<String, double>>,
              AsyncValue<Map<String, double>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
