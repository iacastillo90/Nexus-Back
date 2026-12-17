import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/utils/time_format.dart';
import '../../../../core/widgets/widgets.dart';
import '../../data/datasources/location_datasource.dart';
import '../../domain/entities/geo_post_entity.dart';
import '../../domain/entities/reality_layer_entity.dart';
import '../providers/layer_providers.dart';
import '../widgets/radius_selector.dart';

/// "Cerca de ti": publicaciones geolocalizadas por capa y radio.
class NearbyScreen extends ConsumerWidget {
  const NearbyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layers = ref.watch(realityLayersProvider);
    final selected = ref.watch(selectedLayerProvider);
    final radius = ref.watch(mapRadiusProvider);
    final posts = ref.watch(geoPostsProvider);

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: const Text('Cerca de ti'),
        actions: [
          IconButton(
            tooltip: 'Vista de realidad aumentada',
            icon: const Icon(Icons.view_in_ar),
            onPressed: () => context.push('/layers/ar'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.nexusBlue,
        foregroundColor: AppColors.voidBlack,
        icon: const Icon(Icons.add_location_alt_outlined),
        label: const Text('Publicar aquí'),
        onPressed: () => _openPublishSheet(context, layers, selected),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space12,
                vertical: AppDimensions.space8,
              ),
              children: [
                _LayerChip(
                  label: 'Todas',
                  icon: Icons.layers,
                  color: AppColors.nexusBlue,
                  selected: selected == null,
                  onTap: () =>
                      ref.read(selectedLayerProvider.notifier).selectLayer(null),
                ),
                for (final layer in layers)
                  _LayerChip(
                    label: layer.name,
                    icon: layer.getIconData(),
                    color: layer.getColor(),
                    selected: selected == layer.id,
                    onTap: () => ref
                        .read(selectedLayerProvider.notifier)
                        .selectLayer(layer.id),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.space8),
            child: RadiusSelector(
              selectedRadius: radius,
              onRadiusChanged: (r) =>
                  ref.read(mapRadiusProvider.notifier).setRadius(r),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              color: AppColors.nexusBlue,
              onRefresh: () => ref.read(geoPostsProvider.notifier).refresh(),
              child: posts.when(
                loading: () => const LoadingView(),
                error: (e, _) => _scrollable(_LocationError(error: e)),
                data: (items) => items.isEmpty
                    ? _scrollable(EmptyView(
                        icon: Icons.explore_off_outlined,
                        title: 'Nada por aquí todavía',
                        message:
                            'No hay publicaciones a ${radius.toInt()} km. Prueba con un radio mayor o publica la primera.',
                      ))
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(
                          AppDimensions.space16,
                          AppDimensions.space8,
                          AppDimensions.space16,
                          96,
                        ),
                        itemCount: items.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: AppDimensions.space12),
                        itemBuilder: (_, i) => _GeoPostTile(
                          post: items[i],
                          layer: ref
                              .read(layerDataSourceProvider)
                              .getLayerById(items[i].realityLayer),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Permite pull-to-refresh también en los estados vacíos o de error.
  Widget _scrollable(Widget child) => LayoutBuilder(
        builder: (context, c) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(height: c.maxHeight, child: child),
        ),
      );

  void _openPublishSheet(
    BuildContext context,
    List<RealityLayerEntity> layers,
    String? selected,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.deepSpace,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusLarge),
        ),
      ),
      builder: (_) => _PublishHereSheet(
        layers: layers,
        initialLayer: selected ?? layers.first.id,
      ),
    );
  }
}

class _LayerChip extends StatelessWidget {
  const _LayerChip({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppDimensions.space8),
      child: ChoiceChip(
        selected: selected,
        onSelected: (_) => onTap(),
        avatar: Icon(icon, size: 16, color: selected ? AppColors.voidBlack : color),
        label: Text(label),
        labelStyle: AppTypography.labelMedium.copyWith(
          color: selected ? AppColors.voidBlack : AppColors.textPrimary,
        ),
        selectedColor: color,
        backgroundColor: AppColors.darkMatter,
        showCheckmark: false,
        side: BorderSide(color: selected ? color : AppColors.carbonFiber),
      ),
    );
  }
}

class _GeoPostTile extends StatelessWidget {
  const _GeoPostTile({required this.post, required this.layer});

  final GeoPostEntity post;
  final RealityLayerEntity? layer;

  @override
  Widget build(BuildContext context) {
    final color = layer?.getColor() ?? AppColors.nexusBlue;
    return Material(
      color: AppColors.darkMatter,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        onTap: () => context.push('/post/${post.id}'),
        child: Container(
          padding: const EdgeInsets.all(AppDimensions.space12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            border: Border(left: BorderSide(color: color, width: 3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: AppColors.glassLight,
                    backgroundImage: post.authorAvatar != null
                        ? NetworkImage(post.authorAvatar!)
                        : null,
                    child: post.authorAvatar == null
                        ? Text(
                            post.authorName.isNotEmpty
                                ? post.authorName[0].toUpperCase()
                                : '?',
                            style: AppTypography.labelSmall,
                          )
                        : null,
                  ),
                  const SizedBox(width: AppDimensions.space8),
                  Expanded(
                    child: Text(
                      post.authorName.isEmpty ? 'Usuario' : '@${post.authorName}',
                      style: AppTypography.labelLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (post.distanceLabel != null)
                    Text(
                      post.distanceLabel!,
                      style: AppTypography.labelSmall.copyWith(color: color),
                    ),
                ],
              ),
              const SizedBox(height: AppDimensions.space8),
              Text(
                post.content,
                style: AppTypography.bodyMedium,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppDimensions.space8),
              Row(
                children: [
                  if (layer != null) ...[
                    Icon(layer!.getIconData(), size: 14, color: color),
                    const SizedBox(width: 4),
                    Text(layer!.name,
                        style: AppTypography.labelSmall.copyWith(color: color)),
                    const SizedBox(width: AppDimensions.space12),
                  ],
                  if (post.locationName != null &&
                      post.locationName!.isNotEmpty) ...[
                    const Icon(Icons.place_outlined,
                        size: 14, color: AppColors.textTertiary),
                    const SizedBox(width: 2),
                    Flexible(
                      child: Text(
                        post.locationName!,
                        style: AppTypography.labelSmall
                            .copyWith(color: AppColors.textTertiary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                  const Spacer(),
                  Text(
                    timeAgo(post.createdAt),
                    style: AppTypography.labelSmall
                        .copyWith(color: AppColors.textTertiary),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LocationError extends ConsumerWidget {
  const _LocationError({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final e = error;
    if (e is LocationException) {
      return EmptyView(
        icon: Icons.location_off_outlined,
        title: 'Sin ubicación',
        message: e.message,
        action: NexusButton(
          text: e.needsSettings ? 'Abrir ajustes' : 'Permitir ubicación',
          onPressed: () async {
            if (e.needsSettings) {
              await ref.read(locationDataSourceProvider).openSettings(
                    app: e.appSettings,
                  );
            }
            await ref.read(geoPostsProvider.notifier).refresh();
          },
        ),
      );
    }
    return ErrorView(
      error: e,
      onRetry: () => ref.read(geoPostsProvider.notifier).refresh(),
    );
  }
}

class _PublishHereSheet extends ConsumerStatefulWidget {
  const _PublishHereSheet({required this.layers, required this.initialLayer});

  final List<RealityLayerEntity> layers;
  final String initialLayer;

  @override
  ConsumerState<_PublishHereSheet> createState() => _PublishHereSheetState();
}

class _PublishHereSheetState extends ConsumerState<_PublishHereSheet> {
  final _content = TextEditingController();
  final _place = TextEditingController();
  late String _layer = widget.initialLayer;
  bool _sending = false;

  @override
  void dispose() {
    _content.dispose();
    _place.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _content.text.trim();
    if (text.isEmpty) {
      showMessage(context, 'Escribe algo antes de publicar.', isError: true);
      return;
    }
    setState(() => _sending = true);
    final error = await ref.read(geoPostsProvider.notifier).publishHere(
          content: text,
          realityLayer: _layer,
          locationName: _place.text.trim().isEmpty ? null : _place.text.trim(),
        );
    if (!mounted) return;
    setState(() => _sending = false);
    if (error != null) {
      showMessage(context, error, isError: true);
      return;
    }
    Navigator.of(context).pop();
    showMessage(context, 'Publicado en tu ubicación.');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.space16,
        AppDimensions.space16,
        AppDimensions.space16,
        MediaQuery.of(context).viewInsets.bottom + AppDimensions.space16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Publicar aquí', style: AppTypography.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Quien esté cerca lo verá en esta capa.',
            style: AppTypography.bodySmall
                .copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppDimensions.space16),
          Wrap(
            spacing: AppDimensions.space8,
            runSpacing: AppDimensions.space8,
            children: [
              for (final l in widget.layers)
                _LayerChip(
                  label: l.name,
                  icon: l.getIconData(),
                  color: l.getColor(),
                  selected: _layer == l.id,
                  onTap: () => setState(() => _layer = l.id),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.space12),
          TextField(
            controller: _content,
            maxLength: 5000,
            minLines: 3,
            maxLines: 6,
            autofocus: true,
            decoration: const InputDecoration(hintText: '¿Qué está pasando aquí?'),
          ),
          TextField(
            controller: _place,
            maxLength: 120,
            decoration: const InputDecoration(
              hintText: 'Nombre del lugar (opcional)',
              prefixIcon: Icon(Icons.place_outlined),
            ),
          ),
          const SizedBox(height: AppDimensions.space8),
          NexusButton(
            text: 'Publicar',
            isLoading: _sending,
            onPressed: _sending ? null : _submit,
          ),
        ],
      ),
    );
  }
}
