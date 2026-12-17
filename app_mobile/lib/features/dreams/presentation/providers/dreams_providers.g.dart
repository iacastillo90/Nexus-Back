// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dreams_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Dreams datasource provider

@ProviderFor(dreamsDataSource)
final dreamsDataSourceProvider = DreamsDataSourceProvider._();

/// Dreams datasource provider

final class DreamsDataSourceProvider
    extends
        $FunctionalProvider<
          DreamsDataSource,
          DreamsDataSource,
          DreamsDataSource
        >
    with $Provider<DreamsDataSource> {
  /// Dreams datasource provider
  DreamsDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dreamsDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dreamsDataSourceHash();

  @$internal
  @override
  $ProviderElement<DreamsDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DreamsDataSource create(Ref ref) {
    return dreamsDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DreamsDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DreamsDataSource>(value),
    );
  }
}

String _$dreamsDataSourceHash() => r'fcfdabbfa9b22212dd847aaeaf3e52c24bb04682';

/// Dreams repository provider

@ProviderFor(dreamsRepository)
final dreamsRepositoryProvider = DreamsRepositoryProvider._();

/// Dreams repository provider

final class DreamsRepositoryProvider
    extends
        $FunctionalProvider<
          DreamsRepository,
          DreamsRepository,
          DreamsRepository
        >
    with $Provider<DreamsRepository> {
  /// Dreams repository provider
  DreamsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dreamsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dreamsRepositoryHash();

  @$internal
  @override
  $ProviderElement<DreamsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DreamsRepository create(Ref ref) {
    return dreamsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DreamsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DreamsRepository>(value),
    );
  }
}

String _$dreamsRepositoryHash() => r'13e49b23859743d36a01f88830f5d13f186b8f3e';

/// Dreams list provider

@ProviderFor(DreamsList)
final dreamsListProvider = DreamsListFamily._();

/// Dreams list provider
final class DreamsListProvider
    extends $AsyncNotifierProvider<DreamsList, List<DreamEntity>> {
  /// Dreams list provider
  DreamsListProvider._({
    required DreamsListFamily super.from,
    required DreamStatus? super.argument,
  }) : super(
         retry: null,
         name: r'dreamsListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dreamsListHash();

  @override
  String toString() {
    return r'dreamsListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DreamsList create() => DreamsList();

  @override
  bool operator ==(Object other) {
    return other is DreamsListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dreamsListHash() => r'faf15708a03c31f0b645ac4f9506fec4578cb49b';

/// Dreams list provider

final class DreamsListFamily extends $Family
    with
        $ClassFamilyOverride<
          DreamsList,
          AsyncValue<List<DreamEntity>>,
          List<DreamEntity>,
          FutureOr<List<DreamEntity>>,
          DreamStatus?
        > {
  DreamsListFamily._()
    : super(
        retry: null,
        name: r'dreamsListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Dreams list provider

  DreamsListProvider call({DreamStatus? status}) =>
      DreamsListProvider._(argument: status, from: this);

  @override
  String toString() => r'dreamsListProvider';
}

/// Dreams list provider

abstract class _$DreamsList extends $AsyncNotifier<List<DreamEntity>> {
  late final _$args = ref.$arg as DreamStatus?;
  DreamStatus? get status => _$args;

  FutureOr<List<DreamEntity>> build({DreamStatus? status});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<DreamEntity>>, List<DreamEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<DreamEntity>>, List<DreamEntity>>,
              AsyncValue<List<DreamEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(status: _$args));
  }
}

/// Dream detail provider

@ProviderFor(DreamDetail)
final dreamDetailProvider = DreamDetailFamily._();

/// Dream detail provider
final class DreamDetailProvider
    extends $AsyncNotifierProvider<DreamDetail, DreamEntity> {
  /// Dream detail provider
  DreamDetailProvider._({
    required DreamDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'dreamDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dreamDetailHash();

  @override
  String toString() {
    return r'dreamDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DreamDetail create() => DreamDetail();

  @override
  bool operator ==(Object other) {
    return other is DreamDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dreamDetailHash() => r'8b511b4c8b8057e6d169400838fecda2d5cbd0c3';

/// Dream detail provider

final class DreamDetailFamily extends $Family
    with
        $ClassFamilyOverride<
          DreamDetail,
          AsyncValue<DreamEntity>,
          DreamEntity,
          FutureOr<DreamEntity>,
          String
        > {
  DreamDetailFamily._()
    : super(
        retry: null,
        name: r'dreamDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Dream detail provider

  DreamDetailProvider call(String dreamId) =>
      DreamDetailProvider._(argument: dreamId, from: this);

  @override
  String toString() => r'dreamDetailProvider';
}

/// Dream detail provider

abstract class _$DreamDetail extends $AsyncNotifier<DreamEntity> {
  late final _$args = ref.$arg as String;
  String get dreamId => _$args;

  FutureOr<DreamEntity> build(String dreamId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DreamEntity>, DreamEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DreamEntity>, DreamEntity>,
              AsyncValue<DreamEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Dream contributions provider

@ProviderFor(DreamContributions)
final dreamContributionsProvider = DreamContributionsFamily._();

/// Dream contributions provider
final class DreamContributionsProvider
    extends
        $AsyncNotifierProvider<
          DreamContributions,
          List<DreamContributionEntity>
        > {
  /// Dream contributions provider
  DreamContributionsProvider._({
    required DreamContributionsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'dreamContributionsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$dreamContributionsHash();

  @override
  String toString() {
    return r'dreamContributionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DreamContributions create() => DreamContributions();

  @override
  bool operator ==(Object other) {
    return other is DreamContributionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$dreamContributionsHash() =>
    r'eff491e7c68de7eb47372969be1c18eabbeed24f';

/// Dream contributions provider

final class DreamContributionsFamily extends $Family
    with
        $ClassFamilyOverride<
          DreamContributions,
          AsyncValue<List<DreamContributionEntity>>,
          List<DreamContributionEntity>,
          FutureOr<List<DreamContributionEntity>>,
          String
        > {
  DreamContributionsFamily._()
    : super(
        retry: null,
        name: r'dreamContributionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Dream contributions provider

  DreamContributionsProvider call(String dreamId) =>
      DreamContributionsProvider._(argument: dreamId, from: this);

  @override
  String toString() => r'dreamContributionsProvider';
}

/// Dream contributions provider

abstract class _$DreamContributions
    extends $AsyncNotifier<List<DreamContributionEntity>> {
  late final _$args = ref.$arg as String;
  String get dreamId => _$args;

  FutureOr<List<DreamContributionEntity>> build(String dreamId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<DreamContributionEntity>>,
              List<DreamContributionEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<DreamContributionEntity>>,
                List<DreamContributionEntity>
              >,
              AsyncValue<List<DreamContributionEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
