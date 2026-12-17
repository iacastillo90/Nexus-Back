// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notifications datasource provider

@ProviderFor(notificationsDataSource)
final notificationsDataSourceProvider = NotificationsDataSourceProvider._();

/// Notifications datasource provider

final class NotificationsDataSourceProvider
    extends
        $FunctionalProvider<
          NotificationsDataSource,
          NotificationsDataSource,
          NotificationsDataSource
        >
    with $Provider<NotificationsDataSource> {
  /// Notifications datasource provider
  NotificationsDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsDataSourceHash();

  @$internal
  @override
  $ProviderElement<NotificationsDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationsDataSource create(Ref ref) {
    return notificationsDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationsDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationsDataSource>(value),
    );
  }
}

String _$notificationsDataSourceHash() =>
    r'a462812c3c022360247661c6083a6f141eb18908';

/// Notifications repository provider

@ProviderFor(notificationsRepository)
final notificationsRepositoryProvider = NotificationsRepositoryProvider._();

/// Notifications repository provider

final class NotificationsRepositoryProvider
    extends
        $FunctionalProvider<
          NotificationsRepository,
          NotificationsRepository,
          NotificationsRepository
        >
    with $Provider<NotificationsRepository> {
  /// Notifications repository provider
  NotificationsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotificationsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationsRepository create(Ref ref) {
    return notificationsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationsRepository>(value),
    );
  }
}

String _$notificationsRepositoryHash() =>
    r'f58cb99aad463a5c8722d292adf01bc559edef92';

/// User notifications provider

@ProviderFor(UserNotifications)
final userNotificationsProvider = UserNotificationsProvider._();

/// User notifications provider
final class UserNotificationsProvider
    extends
        $AsyncNotifierProvider<UserNotifications, List<NotificationEntity>> {
  /// User notifications provider
  UserNotificationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userNotificationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userNotificationsHash();

  @$internal
  @override
  UserNotifications create() => UserNotifications();
}

String _$userNotificationsHash() => r'50d2cbd565d1405bfd79c103356ec4c5b96d1f58';

/// User notifications provider

abstract class _$UserNotifications
    extends $AsyncNotifier<List<NotificationEntity>> {
  FutureOr<List<NotificationEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<NotificationEntity>>,
              List<NotificationEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<NotificationEntity>>,
                List<NotificationEntity>
              >,
              AsyncValue<List<NotificationEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Unread notifications count provider

@ProviderFor(UnreadNotificationsCount)
final unreadNotificationsCountProvider = UnreadNotificationsCountProvider._();

/// Unread notifications count provider
final class UnreadNotificationsCountProvider
    extends $AsyncNotifierProvider<UnreadNotificationsCount, int> {
  /// Unread notifications count provider
  UnreadNotificationsCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNotificationsCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNotificationsCountHash();

  @$internal
  @override
  UnreadNotificationsCount create() => UnreadNotificationsCount();
}

String _$unreadNotificationsCountHash() =>
    r'514cd54833a24b8f7151dfa29c2156a06bb91d30';

/// Unread notifications count provider

abstract class _$UnreadNotificationsCount extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
