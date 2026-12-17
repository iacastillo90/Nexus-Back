import '../entities/dream_entity.dart';
import '../entities/dream_contribution_entity.dart';

/// Acceso a sueños colectivos. Los errores llegan como [ApiException]
/// con un mensaje listo para mostrar.
abstract class DreamsRepository {
  Future<List<DreamEntity>> getDreams({
    DreamStatus? status,
    int offset = 0,
    int limit = 20,
  });

  Future<DreamEntity> getDream(String dreamId);

  Future<List<DreamContributionEntity>> getDreamContributions(
    String dreamId, {
    int offset = 0,
    int limit = 50,
  });

  Future<DreamEntity> createDream({
    required String title,
    required String description,
    required int maxContributions,
    List<String>? tags,
  });

  Future<DreamContributionEntity> addContribution({
    required String dreamId,
    required String content,
  });

  Future<({bool liked, int likeCount})> toggleDreamLike(String dreamId);

  Future<({bool liked, int likeCount})> toggleContributionLike(
      String contributionId);

  Future<DreamEntity> archiveDream(String dreamId);
}
