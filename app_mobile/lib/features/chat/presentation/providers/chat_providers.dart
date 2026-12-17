import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_provider.dart';
import '../../../../core/services/socket_service.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/datasources/chat_datasource.dart';
import '../../data/datasources/chat_websocket_datasource.dart';
import '../../data/models/mentor.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../../domain/entities/conversation_entity.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/chat_repository.dart';

part 'chat_providers.g.dart';

@riverpod
ChatDataSource chatDataSource(Ref ref) => ChatDataSource(ref.watch(networkDioProvider));

/// Conexión en vivo del chat; se abre cuando hay sesión.
@Riverpod(keepAlive: true)
ChatWebSocketDataSource chatWebSocketDataSource(Ref ref) {
  final dataSource = ChatWebSocketDataSource(ref.watch(socketServiceProvider));
  if (ref.watch(currentUserProvider) != null) dataSource.connect();
  ref.onDispose(dataSource.dispose);
  return dataSource;
}

@riverpod
Stream<bool> socketStatus(Ref ref) => ref.watch(socketServiceProvider).connectionStatusStream;

@riverpod
ChatRepository chatRepository(Ref ref) => ChatRepositoryImpl(
      chatDataSource: ref.watch(chatDataSourceProvider),
      webSocketDataSource: ref.watch(chatWebSocketDataSourceProvider),
    );

/// Lista de chats, que se reordena cuando llega un mensaje.
@riverpod
class Conversations extends _$Conversations {
  @override
  Future<List<ConversationEntity>> build() async {
    final repo = ref.watch(chatRepositoryProvider);
    final sub = repo.onNewMessage.listen(_onMessage);
    final status = repo.onUserStatus.listen((map) {
      final list = state.value;
      if (list == null) return;
      state = AsyncData([
        for (final c in list) map.containsKey(c.participantId) ? c.copyWith(isOnline: map[c.participantId]!) : c,
      ]);
    });
    ref.onDispose(() {
      sub.cancel();
      status.cancel();
    });
    return _load();
  }

  Future<List<ConversationEntity>> _load() async {
    final result = await ref.read(chatRepositoryProvider).getConversations();
    return result.fold((f) => throw Exception(f.message), (list) => list);
  }

  void _onMessage(MessageEntity message) {
    final list = state.value;
    if (list == null) return;
    final i = list.indexWhere((c) => c.id == message.conversationId);
    if (i == -1) {
      refresh();
      return;
    }
    final updated = list[i].copyWith(
      lastMessage: message.content,
      lastMessageTime: message.timestamp,
      unreadCount: list[i].unreadCount + 1,
    );
    state = AsyncData([updated, ...list.where((c) => c.id != message.conversationId)]);
  }

  /// Marca un chat como leído en la lista (al abrirlo).
  void markSeen(String conversationId) {
    final list = state.value;
    if (list == null) return;
    state = AsyncData([for (final c in list) c.id == conversationId ? c.copyWith(unreadCount: 0) : c]);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_load);
  }
}

/// Chat con otra persona (se crea si todavía no existe).
@riverpod
Future<ConversationEntity> chatConversation(Ref ref, String userId) async {
  final result = await ref.read(chatRepositoryProvider).createConversation(userId);
  return result.fold((f) => throw Exception(f.message), (c) => c);
}

/// Mensajes de un chat, del más nuevo (índice 0) al más viejo.
@riverpod
class ChatMessages extends _$ChatMessages {
  static const int _pageSize = 30;
  Timer? _typingTimer;
  String? _conversationId;
  bool _hasMore = true;
  bool _loadingOlder = false;

  bool get hasMore => _hasMore;

  @override
  Future<List<MessageEntity>> build(String userId) async {
    final conversation = await ref.watch(chatConversationProvider(userId).future);
    final conversationId = conversation.id;
    _conversationId = conversationId;
    final repo = ref.read(chatRepositoryProvider);

    final incoming = repo.onNewMessage.listen((message) {
      if (message.conversationId != conversationId) return;
      final messages = state.value;
      if (messages == null || messages.any((m) => m.id == message.id)) return;
      state = AsyncData([message, ...messages]);
      repo.markAsRead(conversationId);
    });
    final deleted = repo.onMessageDeleted.listen((id) {
      final messages = state.value;
      if (messages == null) return;
      state = AsyncData(messages.where((m) => m.id != id).toList());
    });

    repo.joinConversation(conversationId);
    ref.onDispose(() {
      incoming.cancel();
      deleted.cancel();
      _typingTimer?.cancel();
      repo.leaveConversation(conversationId);
    });

    final page = await _page(0);
    repo.markAsRead(conversationId);
    ref.read(conversationsProvider.notifier).markSeen(conversationId);
    return page;
  }

  Future<List<MessageEntity>> _page(int offset) async {
    final result = await ref.read(chatRepositoryProvider).getMessages(
          conversationId: _conversationId!,
          offset: offset,
          limit: _pageSize,
        );
    return result.fold((f) => throw Exception(f.message), (messages) {
      _hasMore = messages.length >= _pageSize;
      return messages.reversed.toList();
    });
  }

  Future<void> loadOlder() async {
    final current = state.value;
    if (!_hasMore || _loadingOlder || current == null || _conversationId == null) return;
    _loadingOlder = true;
    try {
      final sent = current.where((m) => m.isSent && !m.isSending).length;
      final older = await _page(sent);
      final known = current.map((m) => m.id).toSet();
      state = AsyncData([...current, ...older.where((m) => !known.contains(m.id))]);
    } catch (_) {
      // Se reintenta en el próximo scroll.
    } finally {
      _loadingOlder = false;
    }
  }

  /// Envía un mensaje. Devuelve el error, o null si salió bien.
  Future<String?> sendMessage(String content) async {
    final text = content.trim();
    final conversationId = _conversationId;
    if (text.isEmpty || conversationId == null) return null;
    stopTyping();

    final me = ref.read(currentUserProvider);
    final pending = MessageEntity(
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: me?.id ?? '',
      senderName: me?.username ?? '',
      content: text,
      timestamp: DateTime.now(),
      isSending: true,
      isSent: false,
    );
    state = AsyncData([pending, ...?state.value]);

    final result = await ref.read(chatRepositoryProvider).sendMessage(
          conversationId: conversationId,
          content: text,
        );
    final messages = state.value ?? [];
    return result.fold((f) {
      state = AsyncData(messages.where((m) => m.id != pending.id).toList());
      return f.message;
    }, (saved) {
      state = AsyncData([
        for (final m in messages)
          if (m.id == pending.id) saved else m,
      ]);
      return null;
    });
  }

  /// Borra un mensaje propio. Devuelve el error, o null si salió bien.
  Future<String?> deleteMessage(String messageId) async {
    final before = state.value ?? [];
    state = AsyncData(before.where((m) => m.id != messageId).toList());
    final result = await ref.read(chatRepositoryProvider).deleteMessage(messageId);
    return result.fold((f) {
      state = AsyncData(before);
      return f.message;
    }, (_) => null);
  }

  void startTyping() {
    final id = _conversationId;
    if (id == null) return;
    if (_typingTimer == null || !_typingTimer!.isActive) {
      ref.read(chatRepositoryProvider).startTyping(id);
    }
    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 3), stopTyping);
  }

  void stopTyping() {
    final id = _conversationId;
    if (id == null) return;
    _typingTimer?.cancel();
    ref.read(chatRepositoryProvider).stopTyping(id);
  }
}

/// Quién está escribiendo (por id de persona).
@riverpod
class TypingIndicator extends _$TypingIndicator {
  @override
  Map<String, bool> build() {
    final sub = ref.read(chatRepositoryProvider).onUserTyping.listen((map) {
      state = {...state, ...map};
    });
    ref.onDispose(sub.cancel);
    return {};
  }
}

/// Mentores de IA disponibles.
@riverpod
Future<List<Mentor>> mentors(Ref ref) async {
  final result = await ref.read(chatRepositoryProvider).getMentors();
  return result.fold((f) => throw Exception(f.message), (list) => list);
}

/// Estado de una conversación con un mentor (solo en el teléfono).
class MentorChatState {
  const MentorChatState({this.turns = const [], this.waiting = false});

  /// Del más nuevo (índice 0) al más viejo.
  final List<MentorTurn> turns;
  final bool waiting;
}

@riverpod
class MentorChat extends _$MentorChat {
  @override
  MentorChatState build(String mentorId) => const MentorChatState();

  Future<String?> send(String content) async {
    final text = content.trim();
    if (text.isEmpty || state.waiting) return null;
    final history = state.turns.reversed.toList();
    final mine = MentorTurn(fromMentor: false, content: text, at: DateTime.now());
    state = MentorChatState(turns: [mine, ...state.turns], waiting: true);

    final result = await ref.read(chatRepositoryProvider).askMentor(
          mentorId: mentorId,
          message: text,
          history: history,
        );
    return result.fold((f) {
      state = MentorChatState(
        turns: [
          MentorTurn(fromMentor: false, content: text, at: mine.at, failed: true),
          ...state.turns.skip(1),
        ],
      );
      return f.message;
    }, (reply) {
      state = MentorChatState(
        turns: [MentorTurn(fromMentor: true, content: reply, at: DateTime.now()), ...state.turns],
      );
      return null;
    });
  }
}
