import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../chat/presentation/widgets/chat_composer.dart';
import '../../domain/entities/dream_entity.dart';
import '../providers/dreams_providers.dart';
import '../widgets/contribution_card.dart';

/// Sala de un sueño: la historia que va armando la IA, los aportes y
/// el campo para sumar el tuyo.
class DreamRoomScreen extends ConsumerWidget {
  const DreamRoomScreen({super.key, required this.dreamId});

  final String dreamId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dreamState = ref.watch(dreamDetailProvider(dreamId));
    final contributions = ref.watch(dreamContributionsProvider(dreamId));
    final me = ref.watch(currentUserProvider);
    final dream = dreamState.value;
    final isMine = dream != null && me != null && dream.creatorId == me.id;

    Future<void> refresh() async {
      await Future.wait([
        ref.read(dreamDetailProvider(dreamId).notifier).refresh(),
        ref.read(dreamContributionsProvider(dreamId).notifier).refresh(),
      ]);
    }

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: Text(dream?.title ?? 'Sueño', overflow: TextOverflow.ellipsis),
        actions: [
          if (dream != null)
            IconButton(
              tooltip: dream.isLiked ? 'Quitar me gusta' : 'Me gusta',
              icon: Icon(
                dream.isLiked ? Icons.favorite : Icons.favorite_border,
                color: dream.isLiked ? AppColors.neonPink : null,
              ),
              onPressed: () async {
                final error = await ref
                    .read(dreamDetailProvider(dreamId).notifier)
                    .toggleLike();
                if (error != null && context.mounted) {
                  showMessage(context, error, isError: true);
                }
              },
            ),
          if (isMine && dream.status != DreamStatus.archived)
            PopupMenuButton<String>(
              onSelected: (_) => _confirmArchive(context, ref),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'archive', child: Text('Archivar sueño')),
              ],
            ),
        ],
      ),
      body: dreamState.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(error: e, onRetry: refresh),
        data: (dream) => Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                color: AppColors.cyberPurple,
                onRefresh: refresh,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(child: _DreamHeader(dream: dream)),
                    ...contributions.when(
                      loading: () => [
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(32),
                            child: LoadingView(),
                          ),
                        ),
                      ],
                      error: (e, _) => [
                        SliverToBoxAdapter(
                          child: ErrorView(
                            error: e,
                            onRetry: () => ref
                                .read(dreamContributionsProvider(dreamId)
                                    .notifier)
                                .refresh(),
                          ),
                        ),
                      ],
                      data: (items) => items.isEmpty
                          ? [
                              const SliverToBoxAdapter(
                                child: Padding(
                                  padding: EdgeInsets.all(32),
                                  child: EmptyView(
                                    icon: Icons.edit_note,
                                    title: 'Nadie ha escrito todavía',
                                    message:
                                        'Escribe la primera parte de la historia.',
                                  ),
                                ),
                              ),
                            ]
                          : [
                              SliverPadding(
                                padding: const EdgeInsets.all(
                                    AppDimensions.space16),
                                sliver: SliverList.separated(
                                  itemCount: items.length,
                                  separatorBuilder: (_, __) => const SizedBox(
                                      height: AppDimensions.space12),
                                  itemBuilder: (_, i) => GestureDetector(
                                    onTap: () =>
                                        context.push('/u/${items[i].userId}'),
                                    child: ContributionCard(
                                      contribution: items[i],
                                      onLike: () => ref
                                          .read(dreamContributionsProvider(
                                                  dreamId)
                                              .notifier)
                                          .likeContribution(items[i].id),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                    ),
                  ],
                ),
              ),
            ),
            if (dream.acceptsContributions)
              ChatComposer(
                hint: 'Suma tu parte a la historia',
                maxLength: 1000,
                onSend: (text) async {
                  final error = await ref
                      .read(dreamContributionsProvider(dreamId).notifier)
                      .addContribution(text);
                  if (error != null && context.mounted) {
                    showMessage(context, error, isError: true);
                  }
                  return error == null;
                },
              )
            else
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.space16),
                  child: Text(
                    dream.status == DreamStatus.archived
                        ? 'Este sueño está archivado.'
                        : 'Este sueño ya está completo.',
                    style: AppTypography.bodySmall
                        .copyWith(color: AppColors.textTertiary),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmArchive(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Archivar este sueño?'),
        content: const Text(
            'Nadie podrá sumar más aportes. La historia seguirá visible.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Archivar'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final error =
        await ref.read(dreamDetailProvider(dreamId).notifier).archive();
    if (context.mounted) {
      showMessage(context, error ?? 'Sueño archivado.', isError: error != null);
    }
  }
}

class _DreamHeader extends StatelessWidget {
  const _DreamHeader({required this.dream});

  final DreamEntity dream;

  @override
  Widget build(BuildContext context) {
    final color = dream.getStatusColor();
    return Container(
      margin: const EdgeInsets.all(AppDimensions.space16),
      padding: const EdgeInsets.all(AppDimensions.space16),
      decoration: BoxDecoration(
        color: AppColors.darkMatter,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.carbonFiber),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Por ${dream.creatorName.isEmpty ? 'alguien' : '@${dream.creatorName}'}',
                  style: AppTypography.labelMedium
                      .copyWith(color: AppColors.textSecondary),
                ),
              ),
              Text(
                dream.getTimeRemainingText(),
                style: AppTypography.labelMedium.copyWith(color: color),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space8),
          Text(
            dream.description,
            style: AppTypography.bodyMedium
                .copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppDimensions.space12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: dream.getProgress() / 100,
              minHeight: 6,
              backgroundColor: AppColors.carbonFiber,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${dream.currentContributions} de ${dream.maxContributions} aportes · ${dream.likeCount} me gusta',
            style: AppTypography.labelSmall
                .copyWith(color: AppColors.textTertiary),
          ),
          if (dream.tags.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.space8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final t in dream.tags)
                  Chip(
                    label: Text('#$t'),
                    visualDensity: VisualDensity.compact,
                    backgroundColor: AppColors.glassLight,
                    side: BorderSide.none,
                  ),
              ],
            ),
          ],
          if (dream.narrative != null && dream.narrative!.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.space16),
            Row(
              children: [
                const Icon(Icons.auto_awesome,
                    size: 16, color: AppColors.cyberPurple),
                const SizedBox(width: 6),
                Text(
                  'La historia hasta ahora',
                  style: AppTypography.titleSmall
                      .copyWith(color: AppColors.cyberPurple),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              dream.narrative!,
              style: AppTypography.bodyMedium.copyWith(height: 1.5),
            ),
          ],
        ],
      ),
    );
  }
}
