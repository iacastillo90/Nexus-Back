import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/mentor.dart';
import '../entities/conversation_entity.dart';
import '../entities/message_entity.dart';

/// Chat entre personas y con los mentores de IA.
abstract class ChatRepository {
  Future<Either<Failure, List<ConversationEntity>>> getConversations();

  Future<Either<Failure, ConversationEntity>> createConversation(String recipientId);

  Future<Either<Failure, List<MessageEntity>>> getMessages({
    required String conversationId,
    required int offset,
    required int limit,
  });

  Future<Either<Failure, MessageEntity>> sendMessage({
    required String conversationId,
    required String content,
  });

  Future<Either<Failure, Unit>> markAsRead(String conversationId);

  Future<Either<Failure, Unit>> deleteMessage(String messageId);

  void joinConversation(String conversationId);

  void leaveConversation(String conversationId);

  void startTyping(String conversationId);

  void stopTyping(String conversationId);

  Stream<MessageEntity> get onNewMessage;

  Stream<String> get onMessageDeleted;

  Stream<Map<String, bool>> get onUserTyping;

  Stream<Map<String, bool>> get onUserStatus;

  Future<Either<Failure, List<Mentor>>> getMentors();

  Future<Either<Failure, String>> askMentor({
    required String mentorId,
    required String message,
    required List<MentorTurn> history,
  });
}
