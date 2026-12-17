// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(verifyDataSource)
final verifyDataSourceProvider = VerifyDataSourceProvider._();

final class VerifyDataSourceProvider
    extends
        $FunctionalProvider<
          VerifyDataSource,
          VerifyDataSource,
          VerifyDataSource
        >
    with $Provider<VerifyDataSource> {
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

/// Resultado de la última verificación. `null` mientras se escanea.

@ProviderFor(VerificationResult)
final verificationResultProvider = VerificationResultProvider._();

/// Resultado de la última verificación. `null` mientras se escanea.
final class VerificationResultProvider
    extends
        $AsyncNotifierProvider<VerificationResult, VerificationResultEntity?> {
  /// Resultado de la última verificación. `null` mientras se escanea.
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
    r'f9072d1677f8f9e30726b87cfe72aa90ebba7ecb';

/// Resultado de la última verificación. `null` mientras se escanea.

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
