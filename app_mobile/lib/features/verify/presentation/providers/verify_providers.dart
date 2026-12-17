import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexus_mobile/core/network/dio_provider.dart';
import '../../data/datasources/verify_datasource.dart';
import '../../domain/entities/verification_result_entity.dart';

part 'verify_providers.g.dart';

@riverpod
VerifyDataSource verifyDataSource(Ref ref) {
  return VerifyDataSource(ref.watch(networkDioProvider));
}

/// Resultado de la última verificación. `null` mientras se escanea.
@riverpod
class VerificationResult extends _$VerificationResult {
  @override
  Future<VerificationResultEntity?> build() async => null;

  /// El escáner avisa muchas veces por segundo: solo se atiende la primera
  /// lectura hasta que el usuario vuelva a escanear.
  bool get _busy => state.isLoading || state.value != null;

  Future<void> verifyByQR(String qrData) async {
    if (_busy) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(
        () => ref.read(verifyDataSourceProvider).verifyByQR(qrData));
  }

  Future<void> verifyById(String contentRef) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(
        () => ref.read(verifyDataSourceProvider).verifyById(contentRef.trim()));
  }

  void clear() => state = const AsyncData(null);
}
