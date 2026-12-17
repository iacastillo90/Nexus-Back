import 'package:dio/dio.dart';
import '../../../../core/network/api_error.dart';
import '../models/dream_model.dart';
import '../models/dream_contribution_model.dart';

/// Llamadas HTTP de sueños colectivos (`/dreams`).
class DreamsDataSource {
  final Dio dio;

  DreamsDataSource(this.dio);

  Future<T> _call<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<DreamModel>> getDreams({
    String? status,
    int offset = 0,
    int limit = 20,
  }) =>
      _call(() async {
        final response = await dio.get('/dreams', queryParameters: {
          if (status != null) 'status': status,
          'offset': offset,
          'limit': limit,
        });
        return (response.data as List)
            .map((j) => DreamModel.fromJson(j as Map<String, dynamic>))
            .toList();
      });

  Future<DreamModel> getDream(String dreamId) => _call(() async {
        final response = await dio.get('/dreams/$dreamId');
        return DreamModel.fromJson(response.data as Map<String, dynamic>);
      });

  Future<List<DreamContributionModel>> getDreamContributions(
    String dreamId, {
    int offset = 0,
    int limit = 50,
  }) =>
      _call(() async {
        final response = await dio.get(
          '/dreams/$dreamId/contributions',
          queryParameters: {'offset': offset, 'limit': limit},
        );
        return (response.data as List)
            .map((j) =>
                DreamContributionModel.fromJson(j as Map<String, dynamic>))
            .toList();
      });

  Future<DreamModel> createDream({
    required String title,
    required String description,
    required int maxContributions,
    List<String>? tags,
  }) =>
      _call(() async {
        final response = await dio.post('/dreams', data: {
          'title': title,
          'description': description,
          'maxContributions': maxContributions,
          'tags': tags ?? const <String>[],
        });
        return DreamModel.fromJson(response.data as Map<String, dynamic>);
      });

  Future<DreamContributionModel> addContribution({
    required String dreamId,
    required String content,
  }) =>
      _call(() async {
        final response = await dio.post(
          '/dreams/$dreamId/contributions',
          data: {'content': content},
        );
        return DreamContributionModel.fromJson(
            response.data as Map<String, dynamic>);
      });

  /// Da o quita el "me gusta". Devuelve el estado final.
  Future<({bool liked, int likeCount})> toggleDreamLike(String dreamId) =>
      _call(() async {
        final response = await dio.post('/dreams/$dreamId/like');
        final data = response.data as Map<String, dynamic>;
        return (
          liked: data['liked'] == true,
          likeCount: (data['likeCount'] as num?)?.toInt() ?? 0,
        );
      });

  Future<({bool liked, int likeCount})> toggleContributionLike(
          String contributionId) =>
      _call(() async {
        final response =
            await dio.post('/dreams/contributions/$contributionId/like');
        final data = response.data as Map<String, dynamic>;
        return (
          liked: data['liked'] == true,
          likeCount: (data['likeCount'] as num?)?.toInt() ?? 0,
        );
      });

  /// Solo quien lo creó puede archivarlo.
  Future<DreamModel> archiveDream(String dreamId) => _call(() async {
        final response = await dio.post('/dreams/$dreamId/archive');
        return DreamModel.fromJson(response.data as Map<String, dynamic>);
      });
}
