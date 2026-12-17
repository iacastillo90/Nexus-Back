// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatDataSource)
final chatDataSourceProvider = ChatDataSourceProvider._();

final class ChatDataSourceProvider
    extends $FunctionalProvider<ChatDataSource, ChatDataSource, ChatDataSource>
    with $Provider<ChatDataSource> {
  ChatDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatDataSourceHash();

  @$internal
  @override
  $ProviderElement<ChatDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatDataSource create(Ref ref) {
    return chatDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatDataSource>(value),
    );
  }
}

String _$chatDataSourceHash() => r'8b43d8309d438330cf929d35ae64993505e5ec3d';

/// Conexión en vivo del chat; se abre cuando hay sesión.

@ProviderFor(chatWebSocketDataSource)
final chatWebSocketDataSourceProvider = ChatWebSocketDataSourceProvider._();

/// Conexión en vivo del chat; se abre cuando hay sesión.

final class ChatWebSocketDataSourceProvider
    extends
        $FunctionalProvider<
          ChatWebSocketDataSource,
          ChatWebSocketDataSource,
          ChatWebSocketDataSource
        >
    with $Provider<ChatWebSocketDataSource> {
  /// Conexión en vivo del chat; se abre cuando hay sesión.
  ChatWebSocketDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatWebSocketDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatWebSocketDataSourceHash();

  @$internal
  @override
  $ProviderElement<ChatWebSocketDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChatWebSocketDataSource create(Ref ref) {
    return chatWebSocketDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatWebSocketDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatWebSocketDataSource>(value),
    );
  }
}

String _$chatWebSocketDataSourceHash() =>
    r'33f9ba78f4f04fa5d7d9e03874623395a9780036';

@ProviderFor(socketStatus)
final socketStatusProvider = SocketStatusProvider._();

final class SocketStatusProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  SocketStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'socketStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$socketStatusHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return socketStatus(ref);
  }
}

String _$socketStatusHash() => r'e1ed706ce63af8fcece4aad904b92ddaf2ccc76f';

@ProviderFor(chatRepository)
final chatRepositoryProvider = ChatRepositoryProvider._();

final class ChatRepositoryProvider
    extends $FunctionalProvider<ChatRepository, ChatRepository, ChatRepository>
    with $Provider<ChatRepository> {
  ChatRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRepositoryHash();

  @$internal
  @override
  $ProviderElement<ChatRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatRepository create(Ref ref) {
    return chatRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatRepository>(value),
    );
  }
}

String _$chatRepositoryHash() => r'c48ace0abd4c3cd5484e3188ea2634b537490ddc';

/// Lista de chats, que se reordena cuando llega un mensaje.

@ProviderFor(Conversations)
final conversationsProvider = ConversationsProvider._();

/// Lista de chats, que se reordena cuando llega un mensaje.
final class ConversationsProvider
    extends $AsyncNotifierProvider<Conversations, List<ConversationEntity>> {
  /// Lista de chats, que se reordena cuando llega un mensaje.
  ConversationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversationsHash();

  @$internal
  @override
  Conversations create() => Conversations();
}

String _$conversationsHash() => r'49fbec02b487daaa9e5e26024e282d8faeb430db';

/// Lista de chats, que se reordena cuando llega un mensaje.

abstract class _$Conversations
    extends $AsyncNotifier<List<ConversationEntity>> {
  FutureOr<List<ConversationEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<ConversationEntity>>,
              List<ConversationEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<ConversationEntity>>,
                List<ConversationEntity>
              >,
              AsyncValue<List<ConversationEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Chat con otra persona (se crea si todavía no existe).

@ProviderFor(chatConversation)
final chatConversationProvider = ChatConversationFamily._();

/// Chat con otra persona (se crea si todavía no existe).

final class ChatConversationProvider
    extends
        $FunctionalProvider<
          AsyncValue<ConversationEntity>,
          ConversationEntity,
          FutureOr<ConversationEntity>
        >
    with
        $FutureModifier<ConversationEntity>,
        $FutureProvider<ConversationEntity> {
  /// Chat con otra persona (se crea si todavía no existe).
  ChatConversationProvider._({
    required ChatConversationFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatConversationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatConversationHash();

  @override
  String toString() {
    return r'chatConversationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<ConversationEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ConversationEntity> create(Ref ref) {
    final argument = this.argument as String;
    return chatConversation(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatConversationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatConversationHash() => r'a01b1dd4d5e0afb537d3ff3284e4903aaf3a5dac';

/// Chat con otra persona (se crea si todavía no existe).

final class ChatConversationFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<ConversationEntity>, String> {
  ChatConversationFamily._()
    : super(
        retry: null,
        name: r'chatConversationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Chat con otra persona (se crea si todavía no existe).

  ChatConversationProvider call(String userId) =>
      ChatConversationProvider._(argument: userId, from: this);

  @override
  String toString() => r'chatConversationProvider';
}

/// Mensajes de un chat, del más nuevo (índice 0) al más viejo.

@ProviderFor(ChatMessages)
final chatMessagesProvider = ChatMessagesFamily._();

/// Mensajes de un chat, del más nuevo (índice 0) al más viejo.
final class ChatMessagesProvider
    extends $AsyncNotifierProvider<ChatMessages, List<MessageEntity>> {
  /// Mensajes de un chat, del más nuevo (índice 0) al más viejo.
  ChatMessagesProvider._({
    required ChatMessagesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesHash();

  @override
  String toString() {
    return r'chatMessagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChatMessages create() => ChatMessages();

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesHash() => r'ce76b796a07726c0fffdefb04f7ccfff3063598f';

/// Mensajes de un chat, del más nuevo (índice 0) al más viejo.

final class ChatMessagesFamily extends $Family
    with
        $ClassFamilyOverride<
          ChatMessages,
          AsyncValue<List<MessageEntity>>,
          List<MessageEntity>,
          FutureOr<List<MessageEntity>>,
          String
        > {
  ChatMessagesFamily._()
    : super(
        retry: null,
        name: r'chatMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Mensajes de un chat, del más nuevo (índice 0) al más viejo.

  ChatMessagesProvider call(String userId) =>
      ChatMessagesProvider._(argument: userId, from: this);

  @override
  String toString() => r'chatMessagesProvider';
}

/// Mensajes de un chat, del más nuevo (índice 0) al más viejo.

abstract class _$ChatMessages extends $AsyncNotifier<List<MessageEntity>> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  FutureOr<List<MessageEntity>> build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<MessageEntity>>, List<MessageEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<MessageEntity>>, List<MessageEntity>>,
              AsyncValue<List<MessageEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// Quién está escribiendo (por id de persona).

@ProviderFor(TypingIndicator)
final typingIndicatorProvider = TypingIndicatorProvider._();

/// Quién está escribiendo (por id de persona).
final class TypingIndicatorProvider
    extends $NotifierProvider<TypingIndicator, Map<String, bool>> {
  /// Quién está escribiendo (por id de persona).
  TypingIndicatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'typingIndicatorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$typingIndicatorHash();

  @$internal
  @override
  TypingIndicator create() => TypingIndicator();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, bool> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, bool>>(value),
    );
  }
}

String _$typingIndicatorHash() => r'db72d6a98190745617feda275da8edbe5c015ade';

/// Quién está escribiendo (por id de persona).

abstract class _$TypingIndicator extends $Notifier<Map<String, bool>> {
  Map<String, bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Map<String, bool>, Map<String, bool>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, bool>, Map<String, bool>>,
              Map<String, bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Mentores de IA disponibles.

@ProviderFor(mentors)
final mentorsProvider = MentorsProvider._();

/// Mentores de IA disponibles.

final class MentorsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Mentor>>,
          List<Mentor>,
          FutureOr<List<Mentor>>
        >
    with $FutureModifier<List<Mentor>>, $FutureProvider<List<Mentor>> {
  /// Mentores de IA disponibles.
  MentorsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mentorsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorsHash();

  @$internal
  @override
  $FutureProviderElement<List<Mentor>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Mentor>> create(Ref ref) {
    return mentors(ref);
  }
}

String _$mentorsHash() => r'4354530fd35381f55f21c39c5b8dcac08c972fb5';

@ProviderFor(MentorChat)
final mentorChatProvider = MentorChatFamily._();

final class MentorChatProvider
    extends $NotifierProvider<MentorChat, MentorChatState> {
  MentorChatProvider._({
    required MentorChatFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mentorChatProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mentorChatHash();

  @override
  String toString() {
    return r'mentorChatProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  MentorChat create() => MentorChat();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MentorChatState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MentorChatState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MentorChatProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mentorChatHash() => r'42760f9e4bf3a453f35ec2e5f8c9d9fdfda6e631';

final class MentorChatFamily extends $Family
    with
        $ClassFamilyOverride<
          MentorChat,
          MentorChatState,
          MentorChatState,
          MentorChatState,
          String
        > {
  MentorChatFamily._()
    : super(
        retry: null,
        name: r'mentorChatProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MentorChatProvider call(String mentorId) =>
      MentorChatProvider._(argument: mentorId, from: this);

  @override
  String toString() => r'mentorChatProvider';
}

abstract class _$MentorChat extends $Notifier<MentorChatState> {
  late final _$args = ref.$arg as String;
  String get mentorId => _$args;

  MentorChatState build(String mentorId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MentorChatState, MentorChatState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MentorChatState, MentorChatState>,
              MentorChatState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
