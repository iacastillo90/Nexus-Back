import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../feed/presentation/providers/feed_providers.dart';
import '../../../reality_layers/data/datasources/layer_datasource.dart';
import '../../../reality_layers/presentation/providers/layer_providers.dart';
import '../../../feed/domain/entities/post_visibility.dart';
import '../providers/content_providers.dart';
import '../widgets/media_preview_grid.dart';
import '../../../ai/presentation/draft_check_sheet.dart';
import '../widgets/upload_progress_indicator.dart';

/// Nueva publicación: texto, fotos, capa opcional y ubicación opcional.
class CreatePostScreen extends ConsumerStatefulWidget {
  const CreatePostScreen({super.key});

  @override
  ConsumerState<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends ConsumerState<CreatePostScreen> {
  static const _maxLength = 5000;
  static const _maxMedia = 10;

  final TextEditingController _contentController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  final _layers = LayerDataSource().getLayers();

  String? _layer;
  PostVisibility _visibility = PostVisibility.public;
  bool _withLocation = false;
  bool _locating = false;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _addImage(ImageSource source) async {
    final count = ref.read(createPostControllerProvider).uploadedMedia.length;
    if (count >= _maxMedia) {
      showMessage(context, 'Puedes adjuntar hasta $_maxMedia fotos.',
          isError: true);
      return;
    }
    try {
      final image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      if (image == null) return;
      await ref
          .read(createPostControllerProvider.notifier)
          .uploadMedia(image.path, 'image');
      if (!mounted) return;
      final error = ref.read(createPostControllerProvider).error;
      if (error != null) showMessage(context, error, isError: true);
    } catch (_) {
      if (!mounted) return;
      showMessage(
        context,
        source == ImageSource.camera
            ? 'No pudimos abrir la cámara. Revisa los permisos de la app.'
            : 'No pudimos abrir tus fotos. Revisa los permisos de la app.',
        isError: true,
      );
    }
  }

  Future<void> _createPost() async {
    final content = _contentController.text.trim();
    if (content.isEmpty) {
      showMessage(context, 'Escribe algo antes de publicar.', isError: true);
      return;
    }

    double? lat;
    double? lng;
    if (_withLocation) {
      setState(() => _locating = true);
      try {
        final position =
            await ref.read(locationDataSourceProvider).getCurrentLocation();
        lat = position.latitude;
        lng = position.longitude;
      } catch (e) {
        if (!mounted) return;
        setState(() => _locating = false);
        showError(context, e);
        return;
      }
      if (!mounted) return;
      setState(() => _locating = false);
    }

    final post =
        await ref.read(createPostControllerProvider.notifier).createPost(
              content: content,
              realityLayer: _layer,
              visibility: _visibility.value,
              latitude: lat,
              longitude: lng,
            );
    if (!mounted) return;

    if (post == null) {
      final error = ref.read(createPostControllerProvider).error;
      showMessage(context, error ?? 'No se pudo publicar. Inténtalo de nuevo.',
          isError: true);
      return;
    }

    ref.read(feedControllerProvider.notifier).prepend(post);
    ref.read(createPostControllerProvider.notifier).reset();
    showMessage(context, 'Publicado.');
    context.pop();
  }

  Future<bool> _confirmDiscard() async {
    final state = ref.read(createPostControllerProvider);
    if (_contentController.text.trim().isEmpty && state.uploadedMedia.isEmpty) {
      return true;
    }
    final discard = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Descartar la publicación?'),
        content: const Text('Perderás el texto y las fotos que agregaste.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Seguir editando'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Descartar'),
          ),
        ],
      ),
    );
    if (discard == true) {
      ref.read(createPostControllerProvider.notifier).reset();
    }
    return discard == true;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createPostControllerProvider);
    final busy = state.isCreatingPost || state.isUploading || _locating;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (busy) return;
        final navigator = Navigator.of(context);
        if (await _confirmDiscard()) navigator.pop();
      },
      child: Scaffold(
        backgroundColor: AppColors.voidBlack,
        appBar: AppBar(
          title: const Text('Nueva publicación'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: AppDimensions.space8),
              child: TextButton(
                onPressed: busy ? null : _createPost,
                child: busy && !state.isUploading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        'Publicar',
                        style: AppTypography.labelLarge.copyWith(
                          color: busy
                              ? AppColors.textTertiary
                              : AppColors.nexusBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _contentController,
                enabled: !state.isCreatingPost,
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: '¿Qué quieres compartir?',
                  hintStyle: AppTypography.bodyLarge.copyWith(
                    color: AppColors.textTertiary,
                  ),
                  border: InputBorder.none,
                ),
                maxLength: _maxLength,
                maxLines: null,
                minLines: 5,
                autofocus: true,
              ),
              const SizedBox(height: AppDimensions.space16),
              if (state.uploadedMedia.isNotEmpty) ...[
                MediaPreviewGrid(
                  media: state.uploadedMedia,
                  onRemove: (index) => ref
                      .read(createPostControllerProvider.notifier)
                      .removeMedia(index),
                ),
                const SizedBox(height: AppDimensions.space16),
              ],
              if (state.isUploading) ...[
                UploadProgressIndicator(uploadProgress: state.uploadProgress),
                const SizedBox(height: AppDimensions.space16),
              ],
              Text(
                'Quién la ve',
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppDimensions.space8),
              Wrap(
                spacing: AppDimensions.space8,
                runSpacing: AppDimensions.space8,
                children: [
                  for (final option in PostVisibility.values)
                    ChoiceChip(
                      avatar: Icon(option.icon, size: 16),
                      label: Text(option.label),
                      tooltip: option.description,
                      selected: _visibility == option,
                      onSelected: busy
                          ? null
                          : (_) => setState(() => _visibility = option),
                    ),
                ],
              ),
              const SizedBox(height: AppDimensions.space16),
              Text(
                'Capa (opcional)',
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppDimensions.space8),
              Wrap(
                spacing: AppDimensions.space8,
                runSpacing: AppDimensions.space8,
                children: [
                  for (final layer in _layers)
                    ChoiceChip(
                      avatar: Icon(layer.getIconData(),
                          size: 16, color: layer.getColor()),
                      label: Text(layer.name),
                      selected: _layer == layer.id,
                      onSelected: busy
                          ? null
                          : (selected) =>
                              setState(() => _layer = selected ? layer.id : null),
                    ),
                ],
              ),
              const SizedBox(height: AppDimensions.space8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _withLocation,
                onChanged:
                    busy ? null : (v) => setState(() => _withLocation = v),
                title: const Text('Mostrar en el mapa de Cerca de ti'),
                subtitle: const Text(
                  'Guarda tu ubicación actual con la publicación.',
                ),
              ),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _contentController,
                builder: (context, value, _) => Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: busy || value.text.trim().isEmpty
                        ? null
                        : () => showDraftCheck(context, value.text.trim()),
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Revisar tono y alcance'),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.space8),
              Row(
                children: [
                  Expanded(
                    child: NexusButton(
                      onPressed:
                          busy ? null : () => _addImage(ImageSource.gallery),
                      type: NexusButtonType.secondary,
                      text: 'Galería',
                      icon: Icons.photo_library,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space12),
                  Expanded(
                    child: NexusButton(
                      onPressed:
                          busy ? null : () => _addImage(ImageSource.camera),
                      type: NexusButtonType.secondary,
                      text: 'Cámara',
                      icon: Icons.camera_alt,
                    ),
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
