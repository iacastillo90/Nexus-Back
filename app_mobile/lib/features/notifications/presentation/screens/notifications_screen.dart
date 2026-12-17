import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../providers/notifications_providers.dart';
import '../widgets/notification_card.dart';
import '../../domain/entities/notification_entity.dart';

/// Notifications screen with list and mark as read
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notificationsState = ref.watch(userNotificationsProvider);
    final unreadCount = ref.watch(unreadNotificationsCountProvider);

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              AppColors.nexusBlue,
              AppColors.cyberPurple,
            ],
          ).createShader(bounds),
          child: Text(
            'Notificaciones',
            style: AppTypography.headlineSmall.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            onPressed: () {
              ref.read(userNotificationsProvider.notifier).markAllAsRead();
              ref.read(unreadNotificationsCountProvider.notifier).refresh();
            },
            tooltip: 'Marcar todo como leído',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: AppColors.nexusBlue,
          labelColor: AppColors.nexusBlue,
          unselectedLabelColor: AppColors.textTertiary,
          labelStyle: AppTypography.labelMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
          tabs: [
            Tab(text: 'Todas (${unreadCount.value ?? 0})'),
            const Tab(text: 'Me gusta'),
            const Tab(text: 'Comentarios'),
            const Tab(text: 'Seguidores'),
            const Tab(text: 'Mensajes'),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(userNotificationsProvider.notifier).refresh();
          await ref.read(unreadNotificationsCountProvider.notifier).refresh();
        },
        color: AppColors.nexusBlue,
        backgroundColor: AppColors.darkMatter,
        child: notificationsState.when(
          data: (notifications) {
            if (notifications.isEmpty) {
              return _buildEmptyState();
            }

            return TabBarView(
              controller: _tabController,
              children: [
                _buildNotificationsList(notifications),
                _buildNotificationsList(_filterByType(
                  notifications,
                  NotificationType.like,
                )),
                _buildNotificationsList(_filterByType(
                  notifications,
                  NotificationType.comment,
                )),
                _buildNotificationsList(_filterByType(
                  notifications,
                  NotificationType.follow,
                )),
                _buildNotificationsList(_filterByType(
                  notifications,
                  NotificationType.message,
                )),
              ],
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.nexusBlue),
            ),
          ),
          error: (error, _) => ErrorView(
            error: error,
            onRetry: () =>
                ref.read(userNotificationsProvider.notifier).refresh(),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationsList(List<NotificationEntity> notifications) {
    if (notifications.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.space16),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];

        return NotificationCard(
          notification: notification,
          onTap: () {
            if (!notification.isRead) {
              ref
                  .read(userNotificationsProvider.notifier)
                  .markAsRead(notification.id);
              ref.read(unreadNotificationsCountProvider.notifier).refresh();
            }

            // Navigate to target (post, profile, etc.)
            _handleNotificationTap(notification);
          },
          onDismiss: () {
            ref
                .read(userNotificationsProvider.notifier)
                .deleteNotification(notification.id);
            ref.read(unreadNotificationsCountProvider.notifier).refresh();
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    // Desplazable para que el gesto de recargar funcione también sin avisos.
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        SizedBox(height: 120),
        EmptyView(
          icon: Icons.notifications_none,
          title: 'No tienes notificaciones',
          message: 'Aquí verás los me gusta, comentarios, seguidores y mensajes.',
        ),
      ],
    );
  }

  List<NotificationEntity> _filterByType(
    List<NotificationEntity> notifications,
    NotificationType type,
  ) {
    return notifications.where((n) => n.type == type).toList();
  }

  void _handleNotificationTap(NotificationEntity notification) {
    final target = notification.targetId;
    final actor = notification.actorId;
    switch (notification.type) {
      case NotificationType.like:
      case NotificationType.comment:
        if (target != null) context.push('/post/$target');
      case NotificationType.follow:
        if (actor != null) context.push('/u/$actor');
      case NotificationType.message:
        if (actor != null) context.push('/chat/$actor');
      case NotificationType.system:
        break;
    }
  }
}
