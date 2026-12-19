// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Media upload datasource provider

@ProviderFor(mediaUploadDataSource)
final mediaUploadDataSourceProvider = MediaUploadDataSourceProvider._();

/// Media upload datasource provider

final class MediaUploadDataSourceProvider
    extends
        $FunctionalProvider<
          MediaUploadDataSource,
          MediaUploadDataSource,
          MediaUploadDataSource
        >
    with $Provider<MediaUploadDataSource> {
  /// Media upload datasource provider
  MediaUploadDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaUploadDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaUploadDataSourceHash();

  @$internal
  @override
  $ProviderElement<MediaUploadDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MediaUploadDataSource create(Ref ref) {
    return mediaUploadDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaUploadDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaUploadDataSource>(value),
    );
  }
}

String _$mediaUploadDataSourceHash() =>
    r'ddde62d0e2073b735d91e5d6fbebbfd2fc63f74a';

/// Post creation datasource provider

@ProviderFor(postCreationDataSource)
final postCreationDataSourceProvider = PostCreationDataSourceProvider._();

/// Post creation datasource provider

final class PostCreationDataSourceProvider
    extends
        $FunctionalProvider<
          PostCreationDataSource,
          PostCreationDataSource,
          PostCreationDataSource
        >
    with $Provider<PostCreationDataSource> {
  /// Post creation datasource provider
  PostCreationDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postCreationDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postCreationDataSourceHash();

  @$internal
  @override
  $ProviderElement<PostCreationDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PostCreationDataSource create(Ref ref) {
    return postCreationDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PostCreationDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PostCreationDataSource>(value),
    );
  }
}

String _$postCreationDataSourceHash() =>
    r'5bdc67d2bd6852f81d3b5c6212d798b92acc990a';

/// Content repository provider

@ProviderFor(contentRepository)
final contentRepositoryProvider = ContentRepositoryProvider._();

/// Content repository provider

final class ContentRepositoryProvider
    extends
        $FunctionalProvider<
          ContentRepository,
          ContentRepository,
          ContentRepository
        >
    with $Provider<ContentRepository> {
  /// Content repository provider
  ContentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contentRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contentRepositoryHash();

  @$internal
  @override
  $ProviderElement<ContentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ContentRepository create(Ref ref) {
    return contentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ContentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ContentRepository>(value),
    );
  }
}

String _$contentRepositoryHash() => r'100a58504fdd01dbba673bebc717ccef9a865c84';

/// Create post controller provider

@ProviderFor(CreatePostController)
final createPostControllerProvider = CreatePostControllerProvider._();

/// Create post controller provider
final class CreatePostControllerProvider
    extends $NotifierProvider<CreatePostController, CreatePostState> {
  /// Create post controller provider
  CreatePostControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createPostControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createPostControllerHash();

  @$internal
  @override
  CreatePostController create() => CreatePostController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreatePostState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreatePostState>(value),
    );
  }
}

String _$createPostControllerHash() =>
    r'bb44488095d3f8826e3d0af7b4225d784f38f3d5';

/// Create post controller provider

abstract class _$CreatePostController extends $Notifier<CreatePostState> {
  CreatePostState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CreatePostState, CreatePostState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CreatePostState, CreatePostState>,
              CreatePostState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
