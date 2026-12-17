import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_colors.dart';
import '../../core/widgets/state_views.dart';
import 'moderation.dart';

/// Cuentas bloqueadas, con la opción de desbloquear.
class BlockedUsersScreen extends ConsumerWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blocked = ref.watch(blockedUsersProvider);

    Future<void> unblock(BlockedUser user) async {
      try {
        await ref.read(moderationDataSourceProvider).unblock(user.id);
        ref.invalidate(blockedUsersProvider);
        if (context.mounted) showMessage(context, 'Desbloqueaste a @${user.username}.');
      } catch (e) {
        if (context.mounted) showMessage(context, friendlyError(e), isError: true);
      }
    }

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: const Text('Cuentas bloqueadas'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: blocked.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(blockedUsersProvider)),
        data: (users) => users.isEmpty
            ? const EmptyView(
                icon: Icons.block,
                title: 'No has bloqueado a nadie',
                message: 'Puedes bloquear una cuenta desde su perfil o sus publicaciones.',
              )
            : ListView.separated(
                itemCount: users.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final user = users[i];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.carbonFiber,
                      backgroundImage:
                          user.avatarUrl != null ? NetworkImage(user.avatarUrl!) : null,
                      child: user.avatarUrl == null
                          ? Text(user.username.isEmpty ? '?' : user.username[0].toUpperCase())
                          : null,
                    ),
                    title: Text('@${user.username}'),
                    trailing: TextButton(
                      onPressed: () => unblock(user),
                      child: const Text('Desbloquear'),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
