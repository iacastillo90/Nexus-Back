// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ☁️ **Proveedor de DataSource REST (Chat)**

@ProviderFor(chatDataSource)
final chatDataSourceProvider = ChatDataSourceProvider._();

/// ☁️ **Proveedor de DataSource REST (Chat)**

final class ChatDataSourceProvider
    extends $FunctionalProvider<ChatDataSource, ChatDataSource, ChatDataSource>
    with $Provider<ChatDataSource> {
  /// ☁️ **Proveedor de DataSource REST (Chat)**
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

String _$chatDataSourceHash() => r'817ba7b59e6e9319ebf63b3b7f67f15141a35be8';

/// 🧠 **Proveedor de DataSource de Mentores**

@ProviderFor(mentorDataSource)
final mentorDataSourceProvider = MentorDataSourceProvider._();

/// 🧠 **Proveedor de DataSource de Mentores**

final class MentorDataSourceProvider
    extends
        $FunctionalProvider<
          MentorDataSource,
          MentorDataSource,
          MentorDataSource
        >
    with $Provider<MentorDataSource> {
  /// 🧠 **Proveedor de DataSource de Mentores**
  MentorDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mentorDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mentorDataSourceHash();

  @$internal
  @override
  $ProviderElement<MentorDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MentorDataSource create(Ref ref) {
    return mentorDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MentorDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MentorDataSource>(value),
    );
  }
}

String _$mentorDataSourceHash() => r'0612a97aaf5b11a184c7318798c19a2032d64f63';

/// 🔌 **Proveedor de WebSocket (Singleton)**
///
/// Mantiene la conexión persistente del chat.
/// Se conecta automáticamente cuando el usuario se autentica.

@ProviderFor(chatWebSocketDataSource)
final chatWebSocketDataSourceProvider = ChatWebSocketDataSourceProvider._();

/// 🔌 **Proveedor de WebSocket (Singleton)**
///
/// Mantiene la conexión persistente del chat.
/// Se conecta automáticamente cuando el usuario se autentica.

final class ChatWebSocketDataSourceProvider
    extends
        $FunctionalProvider<
          ChatWebSocketDataSource,
          ChatWebSocketDataSource,
          ChatWebSocketDataSource
        >
    with $Provider<ChatWebSocketDataSource> {
  /// 🔌 **Proveedor de WebSocket (Singleton)**
  ///
  /// Mantiene la conexión persistente del chat.
  /// Se conecta automáticamente cuando el usuario se autentica.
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
    r'e91e6b24ea215d51fadff0b76c5c3719eed25476';

/// 🔌 **Estado de Conexión del Socket**

@ProviderFor(socketStatus)
final socketStatusProvider = SocketStatusProvider._();

/// 🔌 **Estado de Conexión del Socket**

final class SocketStatusProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// 🔌 **Estado de Conexión del Socket**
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

String _$socketStatusHash() => r'ccd6a072202364c4b5e2d2d8f042726f67f6c56c';

/// 🛡️ **Proveedor de Repositorio (Chat)**
///
/// Combina REST y WebSockets.

@ProviderFor(chatRepository)
final chatRepositoryProvider = ChatRepositoryProvider._();

/// 🛡️ **Proveedor de Repositorio (Chat)**
///
/// Combina REST y WebSockets.

final class ChatRepositoryProvider
    extends $FunctionalProvider<ChatRepository, ChatRepository, ChatRepository>
    with $Provider<ChatRepository> {
  /// 🛡️ **Proveedor de Repositorio (Chat)**
  ///
  /// Combina REST y WebSockets.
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

String _$chatRepositoryHash() => r'14a057d48525c95732962bf953965f2816d364be';

/// 👥 **Lista de Mentores**
///
/// Provee la lista estática de mentores AI disponibles.

@ProviderFor(Mentors)
final mentorsProvider = MentorsProvider._();

/// 👥 **Lista de Mentores**
///
/// Provee la lista estática de mentores AI disponibles.
final class MentorsProvider
    extends $NotifierProvider<Mentors, List<MentorEntity>> {
  /// 👥 **Lista de Mentores**
  ///
  /// Provee la lista estática de mentores AI disponibles.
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
  Mentors create() => Mentors();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<MentorEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<MentorEntity>>(value),
    );
  }
}

String _$mentorsHash() => r'b187babc844392136f9f7efb8a15bf454b027e34';

/// 👥 **Lista de Mentores**
///
/// Provee la lista estática de mentores AI disponibles.

abstract class _$Mentors extends $Notifier<List<MentorEntity>> {
  List<MentorEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<MentorEntity>, List<MentorEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<MentorEntity>, List<MentorEntity>>,
              List<MentorEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 💬 **Controlador de Mensajes de Chat**
///
/// Gestiona la lista de mensajes de una conversación específica.
/// Escucha eventos de WebSocket para actualizaciones en tiempo real.
///
/// **Argumentos:**
/// - [mentorId]: ID de la conversación/mentor.

@ProviderFor(ChatMessages)
final chatMessagesProvider = ChatMessagesFamily._();

/// 💬 **Controlador de Mensajes de Chat**
///
/// Gestiona la lista de mensajes de una conversación específica.
/// Escucha eventos de WebSocket para actualizaciones en tiempo real.
///
/// **Argumentos:**
/// - [mentorId]: ID de la conversación/mentor.
final class ChatMessagesProvider
    extends $AsyncNotifierProvider<ChatMessages, List<MessageEntity>> {
  /// 💬 **Controlador de Mensajes de Chat**
  ///
  /// Gestiona la lista de mensajes de una conversación específica.
  /// Escucha eventos de WebSocket para actualizaciones en tiempo real.
  ///
  /// **Argumentos:**
  /// - [mentorId]: ID de la conversación/mentor.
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

String _$chatMessagesHash() => r'99e017b37915297f8bcb7199028894ff794da0ed';

/// 💬 **Controlador de Mensajes de Chat**
///
/// Gestiona la lista de mensajes de una conversación específica.
/// Escucha eventos de WebSocket para actualizaciones en tiempo real.
///
/// **Argumentos:**
/// - [mentorId]: ID de la conversación/mentor.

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

  /// 💬 **Controlador de Mensajes de Chat**
  ///
  /// Gestiona la lista de mensajes de una conversación específica.
  /// Escucha eventos de WebSocket para actualizaciones en tiempo real.
  ///
  /// **Argumentos:**
  /// - [mentorId]: ID de la conversación/mentor.

  ChatMessagesProvider call(String mentorId) =>
      ChatMessagesProvider._(argument: mentorId, from: this);

  @override
  String toString() => r'chatMessagesProvider';
}

/// 💬 **Controlador de Mensajes de Chat**
///
/// Gestiona la lista de mensajes de una conversación específica.
/// Escucha eventos de WebSocket para actualizaciones en tiempo real.
///
/// **Argumentos:**
/// - [mentorId]: ID de la conversación/mentor.

abstract class _$ChatMessages extends $AsyncNotifier<List<MessageEntity>> {
  late final _$args = ref.$arg as String;
  String get mentorId => _$args;

  FutureOr<List<MessageEntity>> build(String mentorId);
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

/// ⌨️ **Indicador de Typing Global**
///
/// Mantiene un mapa de usuarios que están escribiendo.

@ProviderFor(TypingIndicator)
final typingIndicatorProvider = TypingIndicatorProvider._();

/// ⌨️ **Indicador de Typing Global**
///
/// Mantiene un mapa de usuarios que están escribiendo.
final class TypingIndicatorProvider
    extends $NotifierProvider<TypingIndicator, Map<String, bool>> {
  /// ⌨️ **Indicador de Typing Global**
  ///
  /// Mantiene un mapa de usuarios que están escribiendo.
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

String _$typingIndicatorHash() => r'8379d1643b74162b4ef230524b6560fb4cb9638c';

/// ⌨️ **Indicador de Typing Global**
///
/// Mantiene un mapa de usuarios que están escribiendo.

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
