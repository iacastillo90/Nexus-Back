import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/challenge.dart';
import '../providers/challenges_providers.dart';

/// Desafíos: metas con fecha que suman karma al completarlas.
class ChallengesScreen extends ConsumerWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdmin = ref.watch(currentUserProvider)?.role == 'admin';
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.voidBlack,
        appBar: const _ChallengesAppBar(),
        floatingActionButton: isAdmin
            ? FloatingActionButton.extended(
                onPressed: () => context.push('/challenges/new'),
                icon: const Icon(Icons.add),
                label: const Text('Nuevo desafío'),
              )
            : null,
        body: const TabBarView(
          children: [
            _ChallengeList(mine: false),
            _ChallengeList(mine: true),
          ],
        ),
      ),
    );
  }
}

class _ChallengesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ChallengesAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Desafíos'),
      bottom: const TabBar(
        indicatorColor: AppColors.nexusBlue,
        labelColor: AppColors.nexusBlue,
        unselectedLabelColor: AppColors.textTertiary,
        tabs: [Tab(text: 'Abiertos'), Tab(text: 'Los míos')],
      ),
    );
  }
}

class _ChallengeList extends ConsumerWidget {
  const _ChallengeList({required this.mine});

  final bool mine;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = challengesProvider(mine: mine);
    final state = ref.watch(provider);

    Widget fill(Widget child) => LayoutBuilder(
          builder: (_, c) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(height: c.maxHeight, child: child),
          ),
        );

    return RefreshIndicator(
      color: AppColors.nexusBlue,
      onRefresh: () => ref.read(provider.notifier).refresh(),
      child: state.when(
        loading: () => const LoadingView(),
        error: (e, _) => fill(ErrorView(
          error: e,
          onRetry: () => ref.read(provider.notifier).refresh(),
        )),
        data: (items) => items.isEmpty
            ? fill(EmptyView(
                icon: Icons.emoji_events_outlined,
                title: mine
                    ? 'Aún no participas en desafíos'
                    : 'No hay desafíos abiertos ahora',
                message: mine
                    ? 'Únete a uno en la pestaña Abiertos.'
                    : 'Vuelve pronto, se publican nuevos cada semana.',
              ))
            : ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppDimensions.space16),
                itemCount: items.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppDimensions.space12),
                itemBuilder: (_, i) => _ChallengeCard(
                  challenge: items[i],
                  onJoin: () async {
                    final error =
                        await ref.read(provider.notifier).join(items[i].id);
                    if (context.mounted) {
                      showMessage(
                        context,
                        error ?? 'Te uniste a "${items[i].title}".',
                        isError: error != null,
                      );
                    }
                  },
                ),
              ),
      ),
    );
  }
}

class _ChallengeCard extends StatefulWidget {
  const _ChallengeCard({required this.challenge, required this.onJoin});

  final Challenge challenge;
  final Future<void> Function() onJoin;

  @override
  State<_ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends State<_ChallengeCard> {
  bool _joining = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.challenge;
    final color = c.completed
        ? AppColors.karmaVerified
        : switch (c.type) {
            'daily' => AppColors.nexusBlue,
            'weekly' => AppColors.cyberPurple,
            _ => AppColors.holoRose,
          };

    return Container(
      padding: const EdgeInsets.all(AppDimensions.space16),
      decoration: BoxDecoration(
        color: AppColors.darkMatter,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(c.typeLabel,
                    style: AppTypography.labelSmall.copyWith(color: color)),
              ),
              const Spacer(),
              Text(
                c.completed ? 'Completado' : c.timeLeft(),
                style: AppTypography.labelSmall
                    .copyWith(color: AppColors.textTertiary),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space8),
          Text(c.title, style: AppTypography.titleMedium),
          if (c.description != null && c.description!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              c.description!,
              style: AppTypography.bodySmall
                  .copyWith(color: AppColors.textSecondary),
            ),
          ],
          const SizedBox(height: AppDimensions.space8),
          Row(
            children: [
              const Icon(Icons.flag_outlined,
                  size: 16, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Expanded(
                child: Text(c.howTo,
                    style: AppTypography.labelMedium
                        .copyWith(color: AppColors.textSecondary)),
              ),
              if (c.points > 0)
                Text('+${c.points} karma',
                    style: AppTypography.labelMedium
                        .copyWith(color: AppColors.karmaEstablished)),
            ],
          ),
          const SizedBox(height: AppDimensions.space12),
          if (c.joined) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: c.ratio,
                minHeight: 6,
                backgroundColor: AppColors.carbonFiber,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${c.progress} de ${c.goal} · ${c.participantCount} participando',
              style: AppTypography.labelSmall
                  .copyWith(color: AppColors.textTertiary),
            ),
          ] else
            Row(
              children: [
                Expanded(
                  child: Text(
                    c.participantCount == 1
                        ? '1 persona participa'
                        : '${c.participantCount} personas participan',
                    style: AppTypography.labelSmall
                        .copyWith(color: AppColors.textTertiary),
                  ),
                ),
                NexusButton(
                  text: 'Unirme',
                  width: 120,
                  isLoading: _joining,
                  onPressed: _joining
                      ? null
                      : () async {
                          setState(() => _joining = true);
                          await widget.onJoin();
                          if (mounted) setState(() => _joining = false);
                        },
                ),
              ],
            ),
        ],
      ),
    );
  }
}
