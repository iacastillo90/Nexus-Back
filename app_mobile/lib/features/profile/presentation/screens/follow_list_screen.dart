import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/network/dio_provider.dart';
import '../../../../core/widgets/state_views.dart';

/// Una cuenta en una lista de seguidores o seguidos.
class FollowUser {
  const FollowUser({required this.id, required this.username, this.avatarUrl, this.name});

  final String id;
  final String username;
  final String? avatarUrl;
  final String? name;

  factory FollowUser.fromJson(Map<String, dynamic> json) {
    final parts = [json['firstName'], json['lastName']]
        .whereType<String>()
        .where((s) => s.trim().isNotEmpty);
    return FollowUser(
      id: json['id'] as String,
      username: (json['username'] as String?) ?? '',
      avatarUrl: json['avatarUrl'] as String?,
      name: parts.isEmpty ? null : parts.join(' '),
    );
  }
}

enum FollowDirection {
  followers('followers', 'Seguidores'),
  following('following', 'Siguiendo');

  const FollowDirection(this.path, this.title);
  final String path;
  final String title;
}

typedef FollowListArgs = ({String userId, FollowDirection direction});

/// Lista paginada de seguidores o seguidos de una cuenta.
class FollowList extends AsyncNotifier<List<FollowUser>> {
  FollowList(this.args);

  final FollowListArgs args;
  static const int pageSize = 30;
  int _offset = 0;
  bool _hasMore = true;
  bool _loadingMore = false;

  @override
  Future<List<FollowUser>> build() {
    _offset = 0;
    _hasMore = true;
    return _page(0);
  }

  Future<List<FollowUser>> _page(int offset) async {
    try {
      final res = await ref.read(networkDioProvider).get(
        '/users/${args.userId}/${args.direction.path}',
        queryParameters: {'offset': offset, 'limit': pageSize},
      );
      final list = (res.data as List?) ?? const [];
      _offset = offset + list.length;
      _hasMore = list.length >= pageSize;
      return list.map((e) => FollowUser.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (!_hasMore || _loadingMore || current == null) return;
    _loadingMore = true;
    try {
      final more = await _page(_offset);
      state = AsyncData([...current, ...more]);
    } catch (_) {
      // Se queda lo que ya se ve.
    } finally {
      _loadingMore = false;
    }
  }
}

final followListProvider =
    AsyncNotifierProvider.autoDispose.family<FollowList, List<FollowUser>, FollowListArgs>(
  FollowList.new,
);

class FollowListScreen extends ConsumerWidget {
  const FollowListScreen({required this.userId, required this.direction, super.key});

  final String userId;
  final FollowDirection direction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final args = (userId: userId, direction: direction);
    final users = ref.watch(followListProvider(args));

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: Text(direction.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: users.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(followListProvider(args))),
        data: (list) => list.isEmpty
            ? EmptyView(
                icon: Icons.people_outline,
                title: direction == FollowDirection.followers
                    ? 'Todavía no hay seguidores'
                    : 'Todavía no sigue a nadie',
              )
            : NotificationListener<ScrollNotification>(
                onNotification: (n) {
                  if (n.metrics.pixels >= n.metrics.maxScrollExtent - 200) {
                    ref.read(followListProvider(args).notifier).loadMore();
                  }
                  return false;
                },
                child: ListView.separated(
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final user = list[i];
                    return ListTile(
                      onTap: () => context.push('/u/${user.id}'),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.carbonFiber,
                        backgroundImage:
                            user.avatarUrl != null ? NetworkImage(user.avatarUrl!) : null,
                        child: user.avatarUrl == null
                            ? Text(user.username.isEmpty ? '?' : user.username[0].toUpperCase())
                            : null,
                      ),
                      title: Text('@${user.username}'),
                      subtitle: user.name != null ? Text(user.name!) : null,
                      trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                    );
                  },
                ),
              ),
      ),
    );
  }
}
