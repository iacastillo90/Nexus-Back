// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenges_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(challengesDataSource)
final challengesDataSourceProvider = ChallengesDataSourceProvider._();

final class ChallengesDataSourceProvider
    extends
        $FunctionalProvider<
          ChallengesDataSource,
          ChallengesDataSource,
          ChallengesDataSource
        >
    with $Provider<ChallengesDataSource> {
  ChallengesDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'challengesDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$challengesDataSourceHash();

  @$internal
  @override
  $ProviderElement<ChallengesDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChallengesDataSource create(Ref ref) {
    return challengesDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChallengesDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChallengesDataSource>(value),
    );
  }
}

String _$challengesDataSourceHash() =>
    r'17a4c19b8720dcb1b5a175403bbe4849eb146f1b';

/// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).

@ProviderFor(Challenges)
final challengesProvider = ChallengesFamily._();

/// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).
final class ChallengesProvider
    extends $AsyncNotifierProvider<Challenges, List<Challenge>> {
  /// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).
  ChallengesProvider._({
    required ChallengesFamily super.from,
    required bool super.argument,
  }) : super(
         retry: null,
         name: r'challengesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$challengesHash();

  @override
  String toString() {
    return r'challengesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Challenges create() => Challenges();

  @override
  bool operator ==(Object other) {
    return other is ChallengesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$challengesHash() => r'ed3770ce76dde2743152ff5449b7549e7f2e8374';

/// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).

final class ChallengesFamily extends $Family
    with
        $ClassFamilyOverride<
          Challenges,
          AsyncValue<List<Challenge>>,
          List<Challenge>,
          FutureOr<List<Challenge>>,
          bool
        > {
  ChallengesFamily._()
    : super(
        retry: null,
        name: r'challengesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).

  ChallengesProvider call({bool mine = false}) =>
      ChallengesProvider._(argument: mine, from: this);

  @override
  String toString() => r'challengesProvider';
}

/// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).

abstract class _$Challenges extends $AsyncNotifier<List<Challenge>> {
  late final _$args = ref.$arg as bool;
  bool get mine => _$args;

  FutureOr<List<Challenge>> build({bool mine = false});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Challenge>>, List<Challenge>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Challenge>>, List<Challenge>>,
              AsyncValue<List<Challenge>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(mine: _$args));
  }
}
