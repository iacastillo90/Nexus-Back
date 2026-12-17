import 'package:nexus_mobile/core/network/dio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/datasources/notifications_datasource.dart';
import '../../data/repositories/notifications_repository_impl.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../../domain/entities/notification_entity.dart';

part 'notifications_providers.g.dart';

/// Notifications datasource provider
@riverpod
NotificationsDataSource notificationsDataSource(Ref ref) {
  return NotificationsDataSource(ref.watch(networkDioProvider));
}

/// Notifications repository provider
@riverpod
NotificationsRepository notificationsRepository(Ref ref) {
  return NotificationsRepositoryImpl(
    dataSource: ref.watch(notificationsDataSourceProvider),
  );
}

/// User notifications provider
@riverpod
class UserNotifications extends _$UserNotifications {
  @override
  Future<List<NotificationEntity>> build() async {
    final userId = ref.watch(currentUserProvider)?.id;
    if (userId == null) return const [];
    return _loadNotifications(userId);
  }

  Future<List<NotificationEntity>> _loadNotifications(String userId) async {
    final result = await ref.read(notificationsRepositoryProvider).getNotifications(
          userId: userId,
          offset: 0,
          limit: 50,
        );

    return result.fold(
      (failure) => throw Exception(failure.message),
      (notifications) => notifications,
    );
  }

  Future<void> markAsRead(String notificationId) async {
    await ref.read(notificationsRepositoryProvider).markAsRead(notificationId);

    // Update local state
    state.whenData((notifications) {
      final updated = notifications.map((n) {
        if (n.id == notificationId) {
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList();

      state = AsyncData(updated);
    });
  }

  Future<void> markAllAsRead() async {
    final userId = ref.read(currentUserProvider)?.id;
    if (userId == null) return;
    await ref.read(notificationsRepositoryProvider).markAllAsRead(userId);

    // Update local state
    state.whenData((notifications) {
      final updated = notifications.map((n) => n.copyWith(isRead: true)).toList();
      state = AsyncData(updated);
    });
  }

  Future<void> deleteNotification(String notificationId) async {
    await ref
        .read(notificationsRepositoryProvider)
        .deleteNotification(notificationId);

    // Update local state
    state.whenData((notifications) {
      final updated =
          notifications.where((n) => n.id != notificationId).toList();
      state = AsyncData(updated);
    });
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

/// Unread notifications count provider
@riverpod
class UnreadNotificationsCount extends _$UnreadNotificationsCount {
  @override
  Future<int> build() async {
    final userId = ref.watch(currentUserProvider)?.id;
    if (userId == null) return 0;
    final result =
        await ref.read(notificationsRepositoryProvider).getUnreadCount(userId);

    return result.fold(
      (failure) => 0,
      (count) => count,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
