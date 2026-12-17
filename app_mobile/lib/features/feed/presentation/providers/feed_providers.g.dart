// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ☁️ **Proveedor de DataSource Remoto (Feed)**

@ProviderFor(feedRemoteDataSource)
final feedRemoteDataSourceProvider = FeedRemoteDataSourceProvider._();

/// ☁️ **Proveedor de DataSource Remoto (Feed)**

final class FeedRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          FeedRemoteDataSource,
          FeedRemoteDataSource,
          FeedRemoteDataSource
        >
    with $Provider<FeedRemoteDataSource> {
  /// ☁️ **Proveedor de DataSource Remoto (Feed)**
  FeedRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<FeedRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FeedRemoteDataSource create(Ref ref) {
    return feedRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeedRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeedRemoteDataSource>(value),
    );
  }
}

String _$feedRemoteDataSourceHash() =>
    r'5f14e22cb4a6e9f0e2339655f22ae11cca898d17';

/// 🛡️ **Proveedor de Repositorio (Feed)**
///
/// Inyecta la estrategia Offline-First (Remote + Local DB).

@ProviderFor(feedRepository)
final feedRepositoryProvider = FeedRepositoryProvider._();

/// 🛡️ **Proveedor de Repositorio (Feed)**
///
/// Inyecta la estrategia Offline-First (Remote + Local DB).

final class FeedRepositoryProvider
    extends $FunctionalProvider<FeedRepository, FeedRepository, FeedRepository>
    with $Provider<FeedRepository> {
  /// 🛡️ **Proveedor de Repositorio (Feed)**
  ///
  /// Inyecta la estrategia Offline-First (Remote + Local DB).
  FeedRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedRepositoryHash();

  @$internal
  @override
  $ProviderElement<FeedRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FeedRepository create(Ref ref) {
    return feedRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeedRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeedRepository>(value),
    );
  }
}

String _$feedRepositoryHash() => r'3051044750187bbafb519294ae3bae8eb18109df';

/// 📰 **Controlador del Feed (Infinite Scroll)**
///
/// Gestiona la lista de posts del feed principal.
/// Soporta paginación, pull-to-refresh y actualizaciones optimistas.
///
/// **Estado:**
/// - [AsyncValue<List<PostEntity>>]: Lista de posts cargados.

@ProviderFor(FeedController)
final feedControllerProvider = FeedControllerProvider._();

/// 📰 **Controlador del Feed (Infinite Scroll)**
///
/// Gestiona la lista de posts del feed principal.
/// Soporta paginación, pull-to-refresh y actualizaciones optimistas.
///
/// **Estado:**
/// - [AsyncValue<List<PostEntity>>]: Lista de posts cargados.
final class FeedControllerProvider
    extends $AsyncNotifierProvider<FeedController, List<PostEntity>> {
  /// 📰 **Controlador del Feed (Infinite Scroll)**
  ///
  /// Gestiona la lista de posts del feed principal.
  /// Soporta paginación, pull-to-refresh y actualizaciones optimistas.
  ///
  /// **Estado:**
  /// - [AsyncValue<List<PostEntity>>]: Lista de posts cargados.
  FeedControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedControllerHash();

  @$internal
  @override
  FeedController create() => FeedController();
}

String _$feedControllerHash() => r'717a72c8885e80bfe832e0ebf063688cc920eeba';

/// 📰 **Controlador del Feed (Infinite Scroll)**
///
/// Gestiona la lista de posts del feed principal.
/// Soporta paginación, pull-to-refresh y actualizaciones optimistas.
///
/// **Estado:**
/// - [AsyncValue<List<PostEntity>>]: Lista de posts cargados.

abstract class _$FeedController extends $AsyncNotifier<List<PostEntity>> {
  FutureOr<List<PostEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<PostEntity>>, List<PostEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PostEntity>>, List<PostEntity>>,
              AsyncValue<List<PostEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Publicaciones de una persona (para su perfil), con paginación y me gusta.

@ProviderFor(UserPosts)
final userPostsProvider = UserPostsFamily._();

/// Publicaciones de una persona (para su perfil), con paginación y me gusta.
final class UserPostsProvider
    extends $AsyncNotifierProvider<UserPosts, List<PostEntity>> {
  /// Publicaciones de una persona (para su perfil), con paginación y me gusta.
  UserPostsProvider._({
    required UserPostsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userPostsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userPostsHash();

  @override
  String toString() {
    return r'userPostsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  UserPosts create() => UserPosts();

  @override
  bool operator ==(Object other) {
    return other is UserPostsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userPostsHash() => r'a0eb6cb65c6488fccdabb29c553ba2976fa95475';

/// Publicaciones de una persona (para su perfil), con paginación y me gusta.

final class UserPostsFamily extends $Family
    with
        $ClassFamilyOverride<
          UserPosts,
          AsyncValue<List<PostEntity>>,
          List<PostEntity>,
          FutureOr<List<PostEntity>>,
          String
        > {
  UserPostsFamily._()
    : super(
        retry: null,
        name: r'userPostsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Publicaciones de una persona (para su perfil), con paginación y me gusta.

  UserPostsProvider call(String userId) =>
      UserPostsProvider._(argument: userId, from: this);

  @override
  String toString() => r'userPostsProvider';
}

/// Publicaciones de una persona (para su perfil), con paginación y me gusta.

abstract class _$UserPosts extends $AsyncNotifier<List<PostEntity>> {
  late final _$args = ref.$arg as String;
  String get userId => _$args;

  FutureOr<List<PostEntity>> build(String userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<PostEntity>>, List<PostEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PostEntity>>, List<PostEntity>>,
              AsyncValue<List<PostEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// 💬 **Controlador de Detalle de Post**
///
/// Gestiona la vista individual de un post y sus comentarios.
///
/// **Argumentos:**
/// - [postId]: ID del post a cargar.

@ProviderFor(PostDetailController)
final postDetailControllerProvider = PostDetailControllerFamily._();

/// 💬 **Controlador de Detalle de Post**
///
/// Gestiona la vista individual de un post y sus comentarios.
///
/// **Argumentos:**
/// - [postId]: ID del post a cargar.
final class PostDetailControllerProvider
    extends $NotifierProvider<PostDetailController, PostDetailState> {
  /// 💬 **Controlador de Detalle de Post**
  ///
  /// Gestiona la vista individual de un post y sus comentarios.
  ///
  /// **Argumentos:**
  /// - [postId]: ID del post a cargar.
  PostDetailControllerProvider._({
    required PostDetailControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'postDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$postDetailControllerHash();

  @override
  String toString() {
    return r'postDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PostDetailController create() => PostDetailController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PostDetailState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PostDetailState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PostDetailControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$postDetailControllerHash() =>
    r'27932ee27dfb94677b97bacc58c3cb550e1d2160';

/// 💬 **Controlador de Detalle de Post**
///
/// Gestiona la vista individual de un post y sus comentarios.
///
/// **Argumentos:**
/// - [postId]: ID del post a cargar.

final class PostDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PostDetailController,
          PostDetailState,
          PostDetailState,
          PostDetailState,
          String
        > {
  PostDetailControllerFamily._()
    : super(
        retry: null,
        name: r'postDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 💬 **Controlador de Detalle de Post**
  ///
  /// Gestiona la vista individual de un post y sus comentarios.
  ///
  /// **Argumentos:**
  /// - [postId]: ID del post a cargar.

  PostDetailControllerProvider call(String postId) =>
      PostDetailControllerProvider._(argument: postId, from: this);

  @override
  String toString() => r'postDetailControllerProvider';
}

/// 💬 **Controlador de Detalle de Post**
///
/// Gestiona la vista individual de un post y sus comentarios.
///
/// **Argumentos:**
/// - [postId]: ID del post a cargar.

abstract class _$PostDetailController extends $Notifier<PostDetailState> {
  late final _$args = ref.$arg as String;
  String get postId => _$args;

  PostDetailState build(String postId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PostDetailState, PostDetailState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PostDetailState, PostDetailState>,
              PostDetailState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
