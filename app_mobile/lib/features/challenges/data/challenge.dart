import 'package:dio/dio.dart';
import '../../../core/network/api_error.dart';

/// Desafío con el avance de quien lo ve. Backend: `challenge.service.js`.
class Challenge {
  const Challenge({
    required this.id,
    required this.title,
    this.description,
    required this.type,
    required this.goal,
    this.requirementType,
    this.requirementValue,
    required this.points,
    this.badge,
    required this.startDate,
    required this.endDate,
    required this.participantCount,
    required this.joined,
    required this.progress,
    this.status,
  });

  final String id;
  final String title;
  final String? description;

  /// daily, weekly o special.
  final String type;
  final int goal;
  final String? requirementType;
  final Object? requirementValue;
  final int points;
  final String? badge;
  final DateTime startDate;
  final DateTime endDate;
  final int participantCount;
  final bool joined;
  final int progress;

  /// active, completed o failed; null si no participa.
  final String? status;

  bool get completed => status == 'completed';
  double get ratio => goal == 0 ? 0 : (progress / goal).clamp(0, 1).toDouble();

  String get typeLabel => switch (type) {
        'daily' => 'Diario',
        'weekly' => 'Semanal',
        _ => 'Especial',
      };

  /// Qué hay que hacer, en palabras.
  String get howTo {
    if (requirementType == 'post_sentiment') {
      final tone = switch (requirementValue) {
        'positive' => 'con tono positivo',
        'negative' => 'con tono negativo',
        'neutral' => 'con tono neutral',
        _ => '',
      };
      final posts = goal == 1 ? 'una publicación' : '$goal publicaciones';
      return 'Publica $posts $tone'.trim();
    }
    return goal == 1 ? 'Completa 1 acción' : 'Completa $goal acciones';
  }

  /// "Termina en 3 días", "Termina hoy".
  String timeLeft([DateTime? now]) {
    final left = endDate.difference(now ?? DateTime.now());
    if (left.isNegative) return 'Terminó';
    if (left.inDays >= 1) {
      return left.inDays == 1 ? 'Termina mañana' : 'Termina en ${left.inDays} días';
    }
    if (left.inHours >= 1) return 'Termina en ${left.inHours} h';
    return 'Termina pronto';
  }

  factory Challenge.fromJson(Map<String, dynamic> j) {
    final req = (j['requirement'] as Map?) ?? const {};
    final reward = (j['reward'] as Map?) ?? const {};
    return Challenge(
      id: j['id'] as String,
      title: (j['title'] as String?) ?? '',
      description: j['description'] as String?,
      type: (j['type'] as String?) ?? 'special',
      goal: (req['count'] as num?)?.toInt() ?? 1,
      requirementType: req['type'] as String?,
      requirementValue: req['value'],
      points: (reward['points'] as num?)?.toInt() ?? 0,
      badge: reward['badge'] as String?,
      startDate: DateTime.parse(j['startDate'] as String).toLocal(),
      endDate: DateTime.parse(j['endDate'] as String).toLocal(),
      participantCount: (j['participantCount'] as num?)?.toInt() ?? 0,
      joined: j['joined'] == true,
      progress: (j['progress'] as num?)?.toInt() ?? 0,
      status: j['status'] as String?,
    );
  }
}

class ChallengesDataSource {
  ChallengesDataSource(this.dio);

  final Dio dio;

  Future<List<Challenge>> list({bool mine = false}) async {
    try {
      final res = await dio.get(mine ? '/challenges/my' : '/challenges');
      return (res.data as List)
          .map((j) => Challenge.fromJson(j as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Crea un desafío (solo administración). El avance se cuenta con
  /// publicaciones del tono elegido, o de cualquier tono si [tone] es null.
  Future<void> create({
    required String title,
    String? description,
    required String type,
    String? tone,
    required int count,
    required int points,
    String? badge,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      await dio.post('/challenges', data: {
        'title': title,
        if (description != null && description.isNotEmpty) 'description': description,
        'type': type,
        'requirements': {'type': 'post_sentiment', 'value': ?tone, 'count': count},
        'reward': {'points': points, if (badge != null && badge.isNotEmpty) 'badge': badge},
        'startDate': startDate.toUtc().toIso8601String(),
        'endDate': endDate.toUtc().toIso8601String(),
      });
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<Challenge> join(String id) async {
    try {
      final res = await dio.post('/challenges/$id/join');
      return Challenge.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
