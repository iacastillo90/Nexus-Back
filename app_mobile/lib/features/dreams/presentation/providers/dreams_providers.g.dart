// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dreams_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(dreamsDataSource)
final dreamsDataSourceProvider = DreamsDataSourceProvider._();

final class DreamsDataSourceProvider
    extends
        $FunctionalProvider<
          DreamsDataSource,
          DreamsDataSource,
          DreamsDataSource
        >
    with $Provider<DreamsDataSource> {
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

String _$dreamsDataSourceHash() => r'a1b670e400ce228315825795a8702ba39863d21b';

@ProviderFor(dreamsRepository)
final dreamsRepositoryProvider = DreamsRepositoryProvider._();

final class DreamsRepositoryProvider
    extends
        $FunctionalProvider<
          DreamsRepository,
          DreamsRepository,
          DreamsRepository
        >
    with $Provider<DreamsRepository> {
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

String _$dreamsRepositoryHash() => r'a6e538e4754f85a5177cb66431d61909dab0a96f';

/// Lista de sueños (por estado, o todos salvo archivados si es null).

@ProviderFor(DreamsList)
final dreamsListProvider = DreamsListFamily._();

/// Lista de sueños (por estado, o todos salvo archivados si es null).
final class DreamsListProvider
    extends $AsyncNotifierProvider<DreamsList, List<DreamEntity>> {
  /// Lista de sueños (por estado, o todos salvo archivados si es null).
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

String _$dreamsListHash() => r'2283f827ca775c7111efb9cf72ac830f08783371';

/// Lista de sueños (por estado, o todos salvo archivados si es null).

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

  /// Lista de sueños (por estado, o todos salvo archivados si es null).

  DreamsListProvider call({DreamStatus? status}) =>
      DreamsListProvider._(argument: status, from: this);

  @override
  String toString() => r'dreamsListProvider';
}

/// Lista de sueños (por estado, o todos salvo archivados si es null).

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

/// Crea un sueño y devuelve el creado, o lanza un error legible.

@ProviderFor(DreamCreator)
final dreamCreatorProvider = DreamCreatorProvider._();

/// Crea un sueño y devuelve el creado, o lanza un error legible.
final class DreamCreatorProvider
    extends $AsyncNotifierProvider<DreamCreator, DreamEntity?> {
  /// Crea un sueño y devuelve el creado, o lanza un error legible.
  DreamCreatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dreamCreatorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dreamCreatorHash();

  @$internal
  @override
  DreamCreator create() => DreamCreator();
}

String _$dreamCreatorHash() => r'58bce6fe6c43d27a94ccc255df74617c84aef6d3';

/// Crea un sueño y devuelve el creado, o lanza un error legible.

abstract class _$DreamCreator extends $AsyncNotifier<DreamEntity?> {
  FutureOr<DreamEntity?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<DreamEntity?>, DreamEntity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DreamEntity?>, DreamEntity?>,
              AsyncValue<DreamEntity?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
/// narración cuando la IA integra nuevos aportes.

@ProviderFor(DreamDetail)
final dreamDetailProvider = DreamDetailFamily._();

/// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
/// narración cuando la IA integra nuevos aportes.
final class DreamDetailProvider
    extends $AsyncNotifierProvider<DreamDetail, DreamEntity> {
  /// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
  /// narración cuando la IA integra nuevos aportes.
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

String _$dreamDetailHash() => r'58083262b2200237b3054c0ca835911c3826888a';

/// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
/// narración cuando la IA integra nuevos aportes.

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

  /// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
  /// narración cuando la IA integra nuevos aportes.

  DreamDetailProvider call(String dreamId) =>
      DreamDetailProvider._(argument: dreamId, from: this);

  @override
  String toString() => r'dreamDetailProvider';
}

/// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
/// narración cuando la IA integra nuevos aportes.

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

/// Aportes de un sueño, en orden.

@ProviderFor(DreamContributions)
final dreamContributionsProvider = DreamContributionsFamily._();

/// Aportes de un sueño, en orden.
final class DreamContributionsProvider
    extends
        $AsyncNotifierProvider<
          DreamContributions,
          List<DreamContributionEntity>
        > {
  /// Aportes de un sueño, en orden.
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
    r'b600e60d7411d220e7f19cb12dfeef5e64b0985e';

/// Aportes de un sueño, en orden.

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

  /// Aportes de un sueño, en orden.

  DreamContributionsProvider call(String dreamId) =>
      DreamContributionsProvider._(argument: dreamId, from: this);

  @override
  String toString() => r'dreamContributionsProvider';
}

/// Aportes de un sueño, en orden.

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
