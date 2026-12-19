import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_error.dart';
import '../../../core/network/dio_provider.dart';

/// Cómo puede recibirse un borrador.
class EchoPrediction {
  const EchoPrediction({
    required this.estimatedLikes,
    required this.estimatedComments,
    required this.sentiment,
    required this.advice,
    required this.basedOn,
  });

  final int estimatedLikes;
  final int estimatedComments;
  final String sentiment;
  final String advice;

  /// Cuántas publicaciones anteriores parecidas se usaron para estimar.
  final int basedOn;

  factory EchoPrediction.fromJson(Map<String, dynamic> j) => EchoPrediction(
        estimatedLikes: (j['estimatedLikes'] as num?)?.toInt() ?? 0,
        estimatedComments: (j['estimatedComments'] as num?)?.toInt() ?? 0,
        sentiment: (j['sentiment'] as String?) ?? 'neutral',
        advice: (j['advice'] as String?) ?? '',
        basedOn: (j['basedOn'] as num?)?.toInt() ?? 0,
      );
}

/// Resumen de los comentarios de una publicación.
class CommentSummary {
  const CommentSummary({
    required this.summary,
    required this.keyPoints,
    required this.sentiment,
    required this.commentCount,
  });

  final String summary;
  final List<String> keyPoints;
  final String sentiment;
  final int commentCount;

  factory CommentSummary.fromJson(Map<String, dynamic> j) => CommentSummary(
        summary: (j['summary'] as String?) ?? '',
        keyPoints: ((j['keyPoints'] as List?) ?? const []).map((e) => '$e').toList(),
        sentiment: (j['sentiment'] as String?) ?? 'neutral',
        commentCount: (j['commentCount'] as num?)?.toInt() ?? 0,
      );
}

/// Una cuenta en el grafo social.
class GraphNode {
  const GraphNode({
    required this.id,
    required this.username,
    this.followers = 0,
    this.following = 0,
    this.influence = 0,
    this.community = 0,
    this.level,
  });

  final String id;
  final String username;
  final int followers;
  final int following;
  final double influence;
  final int community;

  /// En "Mi red": 0 eres tú, 1 tus conexiones directas, 2 las de ellas.
  final int? level;

  factory GraphNode.fromJson(Map<String, dynamic> j) {
    final meta = (j['metadata'] as Map?) ?? const {};
    return GraphNode(
      id: '${j['id']}',
      username: (j['label'] as String?) ?? (j['username'] as String?) ?? '',
      followers: (meta['followers'] as num?)?.toInt() ?? 0,
      following: (meta['following'] as num?)?.toInt() ?? 0,
      influence: (meta['influence'] as num?)?.toDouble() ?? 0,
      community: (meta['community'] as num?)?.toInt() ?? 0,
      level: (j['level'] as num?)?.toInt(),
    );
  }
}

class GraphEdge {
  const GraphEdge(this.source, this.target);
  final String source;
  final String target;
}

class SocialGraph {
  const SocialGraph({required this.nodes, required this.edges});
  final List<GraphNode> nodes;
  final List<GraphEdge> edges;

  static const empty = SocialGraph(nodes: [], edges: []);

  factory SocialGraph.fromJson(Map<String, dynamic> j) => SocialGraph(
        nodes: ((j['nodes'] as List?) ?? const [])
            .map((e) => GraphNode.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList(),
        edges: ((j['edges'] as List?) ?? const [])
            .map((e) => GraphEdge('${(e as Map)['source']}', '${e['target']}'))
            .toList(),
      );
}

class Influencer {
  const Influencer({required this.userId, required this.username, required this.score, this.avatarUrl});
  final String userId;
  final String username;
  final double score;
  final String? avatarUrl;

  factory Influencer.fromJson(Map<String, dynamic> j) => Influencer(
        userId: '${j['userId']}',
        username: (j['username'] as String?) ?? '',
        score: (j['influenceScore'] as num?)?.toDouble() ?? 0,
        avatarUrl: j['avatarUrl'] as String?,
      );
}

/// Resultado de revisar si un archivo ya se publicó en Nexus.
class MediaCheck {
  const MediaCheck({required this.isDuplicate, this.originalDna});
  final bool isDuplicate;
  final String? originalDna;
}

/// Las ayudas de IA y el grafo social. Todo pasa por el servidor, que
/// guarda las claves y cuenta la cuota diaria del plan.
class AiDataSource {
  AiDataSource(this._dio);
  final Dio _dio;

  Future<T> _call<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      final body = e.response?.data;
      if (body is List<int>) {
        try {
          e.response!.data = jsonDecode(utf8.decode(body));
        } catch (_) {}
      }
      throw ApiException.fromDio(e);
    }
  }

  Map<String, dynamic> _map(Object? data) =>
      data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};

  /// Hasta 3 respuestas cortas al último mensaje.
  Future<List<String>> smartReplies(String message) => _call(() async {
        final res = await _dio.post('/assist/smart-replies', data: {'message': message, 'language': 'es'});
        return ((_map(res.data)['replies'] as List?) ?? const []).map((e) => '$e').toList();
      });

  /// positive, neutral o negative.
  Future<String> sentiment(String text) => _call(() async {
        final res = await _dio.post('/assist/sentiment', data: {'text': text});
        return (_map(res.data)['sentiment'] as String?) ?? 'neutral';
      });

  Future<EchoPrediction> predict(String content) => _call(() async {
        final res = await _dio.post('/echo/predict', data: {'content': content});
        return EchoPrediction.fromJson(_map(res.data));
      });

  /// Una respuesta sugerida con tu estilo. No se envía sola.
  Future<String> autoReply({required String senderId, required String message}) => _call(() async {
        final res = await _dio.post('/echo/auto-reply', data: {'senderId': senderId, 'messageContent': message});
        return (_map(res.data)['reply'] as String?) ?? '';
      });

  Future<CommentSummary> summarize(String postId) => _call(() async {
        final res = await _dio.get('/echo/summarize/$postId');
        return CommentSummary.fromJson(_map(res.data));
      });

  Future<SocialGraph> network({int limit = 100}) => _call(() async {
        final res = await _dio.get('/graph/network', queryParameters: {'limit': limit});
        return SocialGraph.fromJson(_map(res.data));
      });

  Future<SocialGraph> neighborhood(String userId) => _call(() async {
        final res = await _dio.get('/graph/user/$userId/neighborhood', queryParameters: {'depth': 2});
        return SocialGraph.fromJson(_map(res.data));
      });

  Future<List<Influencer>> influencers({int limit = 20}) => _call(() async {
        final res = await _dio.get('/graph/influencers', queryParameters: {'limit': limit});
        final list = res.data is List ? res.data as List : const [];
        return list.map((e) => Influencer.fromJson(Map<String, dynamic>.from(e as Map))).toList();
      });

  /// Voces con las que se puede escuchar una publicación.
  Future<List<String>> voices() => _call(() async {
        final res = await _dio.get('/audio/voices');
        return ((_map(res.data)['voices'] as List?) ?? const []).map((e) => '$e').toList();
      });

  /// El audio (mp3) de una publicación leída con [voice].
  Future<Uint8List> postAudio(String postId, String voice) => _call(() async {
        final res = await _dio.get<List<int>>(
          '/audio/post/$postId',
          queryParameters: {'voice': voice},
          options: Options(responseType: ResponseType.bytes, receiveTimeout: const Duration(minutes: 1)),
        );
        return Uint8List.fromList(res.data ?? const []);
      });

  /// Borra los audios guardados de una publicación propia.
  Future<void> deletePostAudio(String postId) => _call(() => _dio.delete('/audio/post/$postId'));

  /// Cuántas publicaciones de la comunidad tienen cada tono.
  Future<Map<String, int>> communityTone() => _call(() async {
        final data = _map((await _dio.get('/vibes/community')).data);
        return {
          for (final k in const ['positive', 'neutral', 'negative']) k: (data[k] as num?)?.toInt() ?? 0,
        };
      });

  /// ¿Este archivo ya se publicó en Nexus?
  Future<MediaCheck> checkMedia(String path) => _call(() async {
        final form = FormData.fromMap({'media': await MultipartFile.fromFile(path)});
        final data = _map((await _dio.post('/verify/media', data: form)).data);
        return MediaCheck(isDuplicate: data['isDuplicate'] == true, originalDna: data['originalDna'] as String?);
      });

  /// El código de verificación (ADN) de una publicación.
  Future<String?> dnaOf(String postId) => _call(() async {
        final data = _map((await _dio.get('/verify/${Uri.encodeComponent(postId)}/dna')).data);
        return data['dna'] as String?;
      });
}

final aiDataSourceProvider = Provider<AiDataSource>((ref) => AiDataSource(ref.watch(networkDioProvider)));

/// Texto para un tono.
String toneLabel(String sentiment) => switch (sentiment) {
      'positive' => 'Positivo',
      'negative' => 'Negativo',
      'mixed' => 'Mixto',
      _ => 'Neutral',
    };
