import 'package:dio/dio.dart';
import '../../../../core/network/api_error.dart';
import '../models/conversation_model.dart';
import '../models/mentor.dart';
import '../models/message_model.dart';

/// Chat por la API REST (el socket solo avisa en vivo).
class ChatDataSource {
  ChatDataSource(this.dio);

  final Dio dio;

  List<Map<String, dynamic>> _list(dynamic data) {
    final raw = data is List ? data : (data is Map ? data['data'] : null);
    if (raw is! List) return const [];
    return raw.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<List<ConversationModel>> getConversations({int offset = 0, int limit = 50}) async {
    try {
      final response = await dio.get('/conversations', queryParameters: {'offset': offset, 'limit': limit});
      return _list(response.data).map(ConversationModel.fromJson).toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Abre (o recupera) el chat con otra persona.
  Future<ConversationModel> createConversation(String recipientId) async {
    try {
      final response = await dio.post('/conversations', data: {'recipientId': recipientId});
      return ConversationModel.fromJson(Map<String, dynamic>.from(response.data as Map));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Mensajes del más viejo al más nuevo; [offset] cuenta desde el más nuevo.
  Future<List<MessageModel>> getMessages({
    required String conversationId,
    required int offset,
    required int limit,
  }) async {
    try {
      final response = await dio.get(
        '/conversations/$conversationId/messages',
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return _list(response.data).map(MessageModel.fromJson).toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<MessageModel> sendMessage({required String conversationId, required String content}) async {
    try {
      final response = await dio.post('/conversations/$conversationId/messages', data: {'content': content});
      return MessageModel.fromJson(Map<String, dynamic>.from(response.data as Map));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> markRead(String conversationId) async {
    try {
      await dio.post('/conversations/$conversationId/read');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> deleteMessage(String messageId) async {
    try {
      await dio.delete('/messages/$messageId');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<Mentor>> getMentors() async {
    try {
      final response = await dio.get('/assist/mentors');
      return _list(response.data).map(Mentor.fromJson).toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<String> askMentor({
    required String mentorId,
    required String message,
    required List<MentorTurn> history,
  }) async {
    try {
      final response = await dio.post(
        '/assist/mentors/$mentorId/chat',
        data: {
          'message': message,
          'history': history.where((t) => !t.failed).map((t) => t.toJson()).toList(),
        },
      );
      return (response.data as Map)['reply'] as String? ?? '';
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
