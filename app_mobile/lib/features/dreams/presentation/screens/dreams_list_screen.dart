import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/dream_entity.dart';
import '../providers/dreams_providers.dart';
import '../widgets/dream_card.dart';

/// Sueños colectivos: historias que se escriben entre varias personas.
class DreamsListScreen extends StatelessWidget {
  const DreamsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.voidBlack,
        appBar: AppBar(
          title: const Text('Sueños colectivos'),
          bottom: const TabBar(
            indicatorColor: AppColors.cyberPurple,
            labelColor: AppColors.cyberPurple,
            unselectedLabelColor: AppColors.textTertiary,
            tabs: [
              Tab(text: 'Activos'),
              Tab(text: 'Completos'),
              Tab(text: 'Todos'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: AppColors.cyberPurple,
          foregroundColor: AppColors.textPrimary,
          icon: const Icon(Icons.auto_awesome),
          label: const Text('Nuevo sueño'),
          onPressed: () => context.push('/dreams/new'),
        ),
        body: const TabBarView(
          children: [
            _DreamsGrid(status: DreamStatus.active),
            _DreamsGrid(status: DreamStatus.completed),
            _DreamsGrid(status: null),
          ],
        ),
      ),
    );
  }
}

class _DreamsGrid extends ConsumerWidget {
  const _DreamsGrid({required this.status});

  final DreamStatus? status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = dreamsListProvider(status: status);
    final dreams = ref.watch(provider);

    return RefreshIndicator(
      color: AppColors.cyberPurple,
      backgroundColor: AppColors.darkMatter,
      onRefresh: () => ref.read(provider.notifier).refresh(),
      child: dreams.when(
        loading: () => const LoadingView(),
        error: (e, _) => _fill(ErrorView(
          error: e,
          onRetry: () => ref.read(provider.notifier).refresh(),
        )),
        data: (items) {
          if (items.isEmpty) {
            return _fill(EmptyView(
              icon: Icons.nightlight_round,
              title: status == DreamStatus.completed
                  ? 'Aún no hay sueños completos'
                  : 'Aún no hay sueños',
              message: 'Empieza una historia y deja que otros la continúen.',
              action: NexusButton(
                text: 'Crear un sueño',
                onPressed: () => context.push('/dreams/new'),
              ),
            ));
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.pixels > n.metrics.maxScrollExtent - 400) {
                ref.read(provider.notifier).loadMore();
              }
              return false;
            },
            child: GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(
                AppDimensions.space16,
                AppDimensions.space16,
                AppDimensions.space16,
                96,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: AppDimensions.space12,
                mainAxisSpacing: AppDimensions.space12,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => DreamCard(
                dream: items[i],
                onTap: () => context.push('/dreams/${items[i].id}'),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _fill(Widget child) => LayoutBuilder(
        builder: (_, c) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(height: c.maxHeight, child: child),
        ),
      );
}
