import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/widgets/state_views.dart';
import '../../auth/presentation/providers/auth_providers.dart';
import '../data/ai_datasource.dart';

final influencersProvider = FutureProvider.autoDispose<List<Influencer>>(
  (ref) => ref.watch(aiDataSourceProvider).influencers(),
);

final myNetworkProvider = FutureProvider.autoDispose<SocialGraph>((ref) {
  final me = ref.watch(currentUserProvider);
  if (me == null) return Future.value(SocialGraph.empty);
  return ref.watch(aiDataSourceProvider).neighborhood(me.id);
});

final networkMapProvider = FutureProvider.autoDispose<SocialGraph>(
  (ref) => ref.watch(aiDataSourceProvider).network(limit: 120),
);

/// La red de Nexus: quién influye más, tus conexiones y el mapa de comunidades.
class SocialGraphScreen extends StatelessWidget {
  const SocialGraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.voidBlack,
        appBar: AppBar(
          title: const Text('Red'),
          bottom: const TabBar(
            indicatorColor: AppColors.nexusBlue,
            labelColor: AppColors.nexusBlue,
            unselectedLabelColor: AppColors.textTertiary,
            tabs: [Tab(text: 'Influyentes'), Tab(text: 'Mi red'), Tab(text: 'Mapa')],
          ),
        ),
        body: const TabBarView(children: [_Influencers(), _MyNetwork(), _NetworkMap()]),
      ),
    );
  }
}

Widget _avatar(String username, String? url) => CircleAvatar(
      backgroundColor: AppColors.carbonFiber,
      backgroundImage: url != null ? NetworkImage(url) : null,
      child: url == null ? Text(username.isEmpty ? '?' : username[0].toUpperCase()) : null,
    );

class _Influencers extends ConsumerWidget {
  const _Influencers();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(influencersProvider);
    return list.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(influencersProvider)),
      data: (users) => users.isEmpty
          ? const EmptyView(icon: Icons.hub_outlined, title: 'Todavía no hay suficientes conexiones')
          : ListView.separated(
              itemCount: users.length + 1,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) {
                if (i == 0) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Las cuentas con más influencia según quién las sigue y a quién siguen.',
                      style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
                    ),
                  );
                }
                final u = users[i - 1];
                return ListTile(
                  onTap: () => context.push('/u/${u.userId}'),
                  leading: _avatar(u.username, u.avatarUrl),
                  title: Text('@${u.username}'),
                  trailing: Text('#$i', style: AppTypography.titleMedium.copyWith(color: AppColors.nexusBlue)),
                );
              },
            ),
    );
  }
}

class _MyNetwork extends ConsumerWidget {
  const _MyNetwork();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final graph = ref.watch(myNetworkProvider);
    final me = ref.watch(currentUserProvider);
    return graph.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(myNetworkProvider)),
      data: (g) {
        final direct = g.nodes.where((n) => n.level == 1).toList();
        final second = g.nodes.where((n) => n.level == 2).toList();
        if (direct.isEmpty) {
          return const EmptyView(
            icon: Icons.people_outline,
            title: 'Tu red está vacía',
            message: 'Sigue a otras cuentas para ver aquí tus conexiones.',
          );
        }
        Widget section(String title, List<GraphNode> nodes) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(title, style: AppTypography.titleMedium),
                ),
                for (final n in nodes)
                  ListTile(
                    onTap: n.id == me?.id ? null : () => context.push('/u/${n.id}'),
                    leading: _avatar(n.username, null),
                    title: Text('@${n.username}'),
                    subtitle: Text('${n.followers} seguidores'),
                  ),
              ],
            );
        return ListView(
          children: [
            section('Conexiones directas (${direct.length})', direct),
            if (second.isNotEmpty) section('A dos pasos (${second.length})', second),
          ],
        );
      },
    );
  }
}

class _NetworkMap extends ConsumerWidget {
  const _NetworkMap();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final graph = ref.watch(networkMapProvider);
    return graph.when(
      loading: () => const LoadingView(),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(networkMapProvider)),
      data: (g) => g.nodes.length < 2
          ? const EmptyView(icon: Icons.bubble_chart_outlined, title: 'Todavía no hay red que mostrar')
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Cada punto es una cuenta, del color de su comunidad. Más grande, más influencia.',
                    style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
                  ),
                ),
                Expanded(
                  child: InteractiveViewer(
                    minScale: 0.5,
                    maxScale: 4,
                    child: CustomPaint(painter: NetworkPainter(g), size: Size.infinite),
                  ),
                ),
              ],
            ),
    );
  }
}

/// Dibuja el grafo en anillos, una comunidad por sector.
class NetworkPainter extends CustomPainter {
  NetworkPainter(this.graph);
  final SocialGraph graph;

  static const _palette = [
    Color(0xFF00D9FF), Color(0xFFFF006E), Color(0xFF9D4EDD), Color(0xFF00FF85),
    Color(0xFFFFB800), Color(0xFFFF6B35), Color(0xFF4A90E2), Color(0xFFFFD700),
  ];

  /// Posición de cada nodo, agrupado por comunidad alrededor del centro.
  static Map<String, Offset> layout(SocialGraph graph, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) * 0.42;
    final sorted = [...graph.nodes]..sort((a, b) => a.community.compareTo(b.community));
    final positions = <String, Offset>{};
    for (var i = 0; i < sorted.length; i++) {
      final angle = 2 * math.pi * i / sorted.length;
      // Los más influyentes, más cerca del centro.
      final r = radius * (1 - (sorted[i].influence.clamp(0, 1) * 0.5));
      positions[sorted[i].id] = center + Offset(math.cos(angle) * r, math.sin(angle) * r);
    }
    return positions;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final pos = layout(graph, size);
    final edgePaint = Paint()
      ..color = AppColors.textTertiary.withValues(alpha: 0.25)
      ..strokeWidth = 0.8;
    for (final e in graph.edges) {
      final a = pos[e.source];
      final b = pos[e.target];
      if (a != null && b != null) canvas.drawLine(a, b, edgePaint);
    }
    final maxInfluence = graph.nodes.fold<double>(0, (m, n) => math.max(m, n.influence));
    for (final n in graph.nodes) {
      final p = pos[n.id]!;
      final rel = maxInfluence == 0 ? 0.0 : n.influence / maxInfluence;
      canvas.drawCircle(p, 3 + rel * 9, Paint()..color = _palette[n.community % _palette.length]);
      if (rel > 0.6) {
        final tp = TextPainter(
          text: TextSpan(text: '@${n.username}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: 120);
        tp.paint(canvas, p + const Offset(8, -6));
      }
    }
  }

  @override
  bool shouldRepaint(NetworkPainter old) => old.graph != graph;
}
