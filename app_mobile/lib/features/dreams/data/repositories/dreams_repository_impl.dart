import '../../domain/entities/dream_entity.dart';
import '../../domain/entities/dream_contribution_entity.dart';
import '../../domain/repositories/dreams_repository.dart';
import '../datasources/dreams_datasource.dart';

class DreamsRepositoryImpl implements DreamsRepository {
  final DreamsDataSource dataSource;

  DreamsRepositoryImpl({required this.dataSource});

  @override
  Future<List<DreamEntity>> getDreams({
    DreamStatus? status,
    int offset = 0,
    int limit = 20,
  }) async {
    final models = await dataSource.getDreams(
      status: status?.name,
      offset: offset,
      limit: limit,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<DreamEntity> getDream(String dreamId) async =>
      (await dataSource.getDream(dreamId)).toEntity();

  @override
  Future<List<DreamContributionEntity>> getDreamContributions(
    String dreamId, {
    int offset = 0,
    int limit = 50,
  }) async {
    final models = await dataSource.getDreamContributions(dreamId,
        offset: offset, limit: limit);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<DreamEntity> createDream({
    required String title,
    required String description,
    required int maxContributions,
    List<String>? tags,
  }) async =>
      (await dataSource.createDream(
        title: title,
        description: description,
        maxContributions: maxContributions,
        tags: tags,
      ))
          .toEntity();

  @override
  Future<DreamContributionEntity> addContribution({
    required String dreamId,
    required String content,
  }) async =>
      (await dataSource.addContribution(dreamId: dreamId, content: content))
          .toEntity();

  @override
  Future<({bool liked, int likeCount})> toggleDreamLike(String dreamId) =>
      dataSource.toggleDreamLike(dreamId);

  @override
  Future<({bool liked, int likeCount})> toggleContributionLike(
          String contributionId) =>
      dataSource.toggleContributionLike(contributionId);

  @override
  Future<DreamEntity> archiveDream(String dreamId) async =>
      (await dataSource.archiveDream(dreamId)).toEntity();
}
