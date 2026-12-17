import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexus_mobile/core/network/dio_provider.dart';
import '../../data/challenge.dart';

part 'challenges_providers.g.dart';

@riverpod
ChallengesDataSource challengesDataSource(Ref ref) =>
    ChallengesDataSource(ref.watch(networkDioProvider));

/// Desafíos abiertos ([mine] = false) o en los que participo ([mine] = true).
@riverpod
class Challenges extends _$Challenges {
  @override
  Future<List<Challenge>> build({bool mine = false}) =>
      ref.read(challengesDataSourceProvider).list(mine: mine);

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// Devuelve un error legible o null.
  Future<String?> join(String id) async {
    try {
      final joined = await ref.read(challengesDataSourceProvider).join(id);
      final current = state.value;
      if (current != null) {
        state = AsyncData([for (final c in current) c.id == id ? joined : c]);
      }
      ref.invalidate(challengesProvider(mine: !mine));
      return null;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    }
  }
}
