// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Verify datasource provider

@ProviderFor(verifyDataSource)
final verifyDataSourceProvider = VerifyDataSourceProvider._();

/// Verify datasource provider

final class VerifyDataSourceProvider
    extends
        $FunctionalProvider<
          VerifyDataSource,
          VerifyDataSource,
          VerifyDataSource
        >
    with $Provider<VerifyDataSource> {
  /// Verify datasource provider
  VerifyDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verifyDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verifyDataSourceHash();

  @$internal
  @override
  $ProviderElement<VerifyDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VerifyDataSource create(Ref ref) {
    return verifyDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VerifyDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VerifyDataSource>(value),
    );
  }
}

String _$verifyDataSourceHash() => r'53c8be900ccdcd2e2130ae4311b1d8a0656b72be';

/// Verify repository provider

@ProviderFor(verifyRepository)
final verifyRepositoryProvider = VerifyRepositoryProvider._();

/// Verify repository provider

final class VerifyRepositoryProvider
    extends
        $FunctionalProvider<
          VerifyRepository,
          VerifyRepository,
          VerifyRepository
        >
    with $Provider<VerifyRepository> {
  /// Verify repository provider
  VerifyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verifyRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verifyRepositoryHash();

  @$internal
  @override
  $ProviderElement<VerifyRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VerifyRepository create(Ref ref) {
    return verifyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VerifyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VerifyRepository>(value),
    );
  }
}

String _$verifyRepositoryHash() => r'8834773c83136a2a645dfb54108695c9d5a1bac3';

/// Verification result provider

@ProviderFor(VerificationResult)
final verificationResultProvider = VerificationResultProvider._();

/// Verification result provider
final class VerificationResultProvider
    extends
        $AsyncNotifierProvider<VerificationResult, VerificationResultEntity?> {
  /// Verification result provider
  VerificationResultProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verificationResultProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verificationResultHash();

  @$internal
  @override
  VerificationResult create() => VerificationResult();
}

String _$verificationResultHash() =>
    r'd4bc4bb4d2df133760a63a1b87cf25d54f235a17';

/// Verification result provider

abstract class _$VerificationResult
    extends $AsyncNotifier<VerificationResultEntity?> {
  FutureOr<VerificationResultEntity?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<VerificationResultEntity?>,
              VerificationResultEntity?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<VerificationResultEntity?>,
                VerificationResultEntity?
              >,
              AsyncValue<VerificationResultEntity?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Content DNA provider

@ProviderFor(ContentDNA)
final contentDNAProvider = ContentDNAFamily._();

/// Content DNA provider
final class ContentDNAProvider
    extends $AsyncNotifierProvider<ContentDNA, String?> {
  /// Content DNA provider
  ContentDNAProvider._({
    required ContentDNAFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'contentDNAProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$contentDNAHash();

  @override
  String toString() {
    return r'contentDNAProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ContentDNA create() => ContentDNA();

  @override
  bool operator ==(Object other) {
    return other is ContentDNAProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$contentDNAHash() => r'd6d72918789b8a05845bd81e51e52fa778975e21';

/// Content DNA provider

final class ContentDNAFamily extends $Family
    with
        $ClassFamilyOverride<
          ContentDNA,
          AsyncValue<String?>,
          String?,
          FutureOr<String?>,
          String
        > {
  ContentDNAFamily._()
    : super(
        retry: null,
        name: r'contentDNAProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Content DNA provider

  ContentDNAProvider call(String contentId) =>
      ContentDNAProvider._(argument: contentId, from: this);

  @override
  String toString() => r'contentDNAProvider';
}

/// Content DNA provider

abstract class _$ContentDNA extends $AsyncNotifier<String?> {
  late final _$args = ref.$arg as String;
  String get contentId => _$args;

  FutureOr<String?> build(String contentId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
