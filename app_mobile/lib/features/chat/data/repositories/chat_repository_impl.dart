import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/conversation_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_datasource.dart';
import '../datasources/chat_websocket_datasource.dart';
import '../models/mentor.dart';

class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl({
    required this.chatDataSource,
    required this.webSocketDataSource,
  });

  final ChatDataSource chatDataSource;
  final ChatWebSocketDataSource webSocketDataSource;

  Future<Either<Failure, T>> _run<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ConversationEntity>>> getConversations() =>
      _run(() async => (await chatDataSource.getConversations()).map((c) => c.toEntity()).toList());

  @override
  Future<Either<Failure, ConversationEntity>> createConversation(String recipientId) =>
      _run(() async => (await chatDataSource.createConversation(recipientId)).toEntity());

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages({
    required String conversationId,
    required int offset,
    required int limit,
  }) =>
      _run(() async => (await chatDataSource.getMessages(
            conversationId: conversationId,
            offset: offset,
            limit: limit,
          ))
              .map((m) => m.toEntity())
              .toList());

  @override
  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String content,
  }) =>
      _run(() async => (await chatDataSource.sendMessage(conversationId: conversationId, content: content)).toEntity());

  @override
  Future<Either<Failure, Unit>> markAsRead(String conversationId) => _run(() async {
        await chatDataSource.markRead(conversationId);
        return unit;
      });

  @override
  Future<Either<Failure, Unit>> deleteMessage(String messageId) => _run(() async {
        await chatDataSource.deleteMessage(messageId);
        return unit;
      });

  @override
  void joinConversation(String conversationId) => webSocketDataSource.joinConversation(conversationId);

  @override
  void leaveConversation(String conversationId) => webSocketDataSource.leaveConversation(conversationId);

  @override
  void startTyping(String conversationId) => webSocketDataSource.startTyping(conversationId);

  @override
  void stopTyping(String conversationId) => webSocketDataSource.stopTyping(conversationId);

  @override
  Stream<MessageEntity> get onNewMessage => webSocketDataSource.onNewMessage.map((m) => m.toEntity());

  @override
  Stream<String> get onMessageDeleted => webSocketDataSource.onMessageDeleted;

  @override
  Stream<Map<String, bool>> get onUserTyping => webSocketDataSource.onUserTyping;

  @override
  Stream<Map<String, bool>> get onUserStatus => webSocketDataSource.onUserStatus;

  @override
  Future<Either<Failure, List<Mentor>>> getMentors() => _run(chatDataSource.getMentors);

  @override
  Future<Either<Failure, String>> askMentor({
    required String mentorId,
    required String message,
    required List<MentorTurn> history,
  }) =>
      _run(() => chatDataSource.askMentor(mentorId: mentorId, message: message, history: history));
}
