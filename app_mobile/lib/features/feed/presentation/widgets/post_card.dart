import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/time_format.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../moderation/moderation.dart';
import '../providers/feed_providers.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/entities/post_visibility.dart';
import 'karma_ring_avatar.dart';
import 'media_viewer.dart';

/// 🃏 **Tarjeta de Publicación (Widget)**
///
/// Componente visual principal del Feed.
/// Muestra contenido, autor y acciones sociales con efecto "Glassmorphism".
///
/// **Características:**
/// - Avatar con anillo de Karma.
/// - Visualización de medios (Imágenes/Video).
/// - Botones de interacción (Like, Comment, Share).
/// - Soporte para gestos (Tap para detalles).
class PostCard extends StatelessWidget {
  final PostEntity post;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onBookmark;
  final VoidCallback? onTap;

  const PostCard({
    super.key,
    required this.post,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onBookmark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 🤖 AI Post Detection
    final isAI = post.realityLayer == 'digital' || post.username == 'NexusBot';
    
    // 🛡️ Content DNA Verification
    final isVerified = post.contentDNA != null;
    
    // Border Color Logic
    Color borderColor = Colors.transparent;
    if (isVerified) borderColor = AppColors.karmaVerified; // Green
    if (isAI) borderColor = AppColors.nexusBlue; // Cyan for AI
    
    // Background Gradient for AI
    final backgroundGradient = isAI 
      ? LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.nexusBlue.withValues(alpha: 0.15),
            Colors.transparent,
          ],
        )
      : null;

    return NexusCard(
      onTap: onTap,
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.space16,
        vertical: AppDimensions.space8,
      ),
      padding: EdgeInsets.zero,
      // Custom decoration properties for NexusCard if it accepts them, 
      // otherwise we might need to wrap the content or modify NexusCard.
      // Assuming NexusCard allows some customization or we wrap the child.
      // Since NexusCard is a custom widget, let's assume we can't easily change its internal decoration 
      // without modifying it, but we can wrap the content or use a Container inside.
      // However, to get the border *on* the card, we might need to modify NexusCard or use a Container *around* it?
      // No, NexusCard likely has a border property or we can wrap it. 
      // Let's wrap the child in a Container that provides the visual cues if NexusCard is rigid.
      // BUT, to look good, the border should be on the card itself.
      // Let's assume for this refactor we use a Container with the same styling as NexusCard but with our custom properties,
      // OR we just use the child to render the effects if NexusCard is transparent.
      // Actually, looking at the previous code, NexusCard was used. 
      // Let's try to use a Container with BoxDecoration to simulate the "Cyberpunk" look directly here if needed,
      // or better, let's assume NexusCard is just a wrapper and we can put a Container inside.
      // Wait, if NexusCard provides the glass effect, we want to keep it.
      // Let's wrap the inner content in a Container that has the gradient.
      // For the border, we might need to wrap the NexusCard in a Container with a border if NexusCard doesn't support it.
      
      child: Container(
        decoration: BoxDecoration(
          gradient: backgroundGradient,
          border: Border.all(color: borderColor.withValues(alpha: 0.5), width: isVerified || isAI ? 1.5 : 0),
          borderRadius: BorderRadius.circular(24), // Match NexusCard radius
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header (Avatar + Username + Time)
            Padding(
              padding: const EdgeInsets.all(AppDimensions.space16),
              child: Row(
                children: [
                  KarmaRingAvatar(
                    imageUrl: post.userAvatar,
                    initials: _getInitials(post.username),
                    size: 48,
                    karmaScore: (post.userKarma / 1000).clamp(0.0, 1.0),
                  ),
                  const SizedBox(width: AppDimensions.space12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              post.username ?? 'Cuenta eliminada',
                              style: AppTypography.titleSmall.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (isVerified) ...[
                              const SizedBox(width: 4),
                              GestureDetector(
                                onTap: () {
                                  context.push(
                                    '/verify/certificate',
                                    extra: {
                                      'contentDNA': post.contentDNA,
                                      'authorUsername': post.username ?? '',
                                      'timestamp': shortDate(post.createdAt),
                                    },
                                  );
                                },
                                child: const Icon(
                                  Icons.verified,
                                  color: AppColors.karmaVerified, // Neon Green
                                  size: 16,
                                ),
                              ),
                            ],
                            if (isAI) ...[
                              const SizedBox(width: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.nexusBlue.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: AppColors.nexusBlue.withValues(alpha: 0.5)),
                                ),
                                child: Text(
                                  'AI',
                                  style: AppTypography.labelSmall.copyWith(
                                    fontSize: 8,
                                    color: AppColors.nexusBlue,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              post.timeAgo,
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                            if (post.visibility != PostVisibility.public.value) ...[
                              const SizedBox(width: 6),
                              Tooltip(
                                message: PostVisibility.fromValue(post.visibility).description,
                                child: Icon(
                                  PostVisibility.fromValue(post.visibility).icon,
                                  size: 14,
                                  color: AppColors.textTertiary,
                                  semanticLabel: PostVisibility.fromValue(post.visibility).description,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, _) => IconButton(
                      tooltip: 'Más opciones',
                      icon: const Icon(
                        Icons.more_vert,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () => _showMenu(context, ref),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space16,
              ),
              child: Text(
                post.content,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                  fontFamily: isAI ? 'Courier' : null, // Monospace for AI
                ),
              ),
            ),

            // Media (if available)
            if (post.hasImages) ...[
              const SizedBox(height: AppDimensions.space12),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => MediaViewer(
                        mediaUrls: post.mediaUrls!,
                        initialIndex: 0,
                        heroTag: 'post_image_${post.id}',
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                  child: Hero(
                    tag: 'post_image_${post.id}',
                    child: CachedNetworkImage(
                      imageUrl: post.mediaUrls!.first,
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 250,
                        color: AppColors.shadowGrey,
                        child: const Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.nexusBlue,
                            ),
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 250,
                        color: AppColors.shadowGrey,
                        child: const Icon(
                          Icons.error_outline,
                          color: AppColors.errorFlare,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],

            const SizedBox(height: AppDimensions.space12),

            // Actions (Like, Comment, Share, Bookmark)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space8,
                vertical: AppDimensions.space8,
              ),
              child: Row(
                children: [
                  _ActionButton(
                    icon: post.isLiked
                        ? Icons.favorite
                        : Icons.favorite_border,
                    label: PostEntity.formatCount(post.likesCount),
                    color: post.isLiked ? AppColors.holoRose : null,
                    onPressed: onLike,
                  ),

                  const SizedBox(width: AppDimensions.space8),

                  _ActionButton(
                    icon: Icons.chat_bubble_outline,
                    label: PostEntity.formatCount(post.commentsCount),
                    onPressed: onComment,
                  ),

                  const SizedBox(width: AppDimensions.space8),

                  _ActionButton(
                    icon: Icons.share_outlined,
                    label: PostEntity.formatCount(post.sharesCount),
                    onPressed: onShare,
                  ),

                  const Spacer(),

                  IconButton(
                    icon: Icon(
                      post.isBookmarked
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      color: post.isBookmarked
                          ? AppColors.nexusBlue
                          : AppColors.textSecondary,
                    ),
                    onPressed: onBookmark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper to safely get initials from username
  String _getInitials(String? username) {
    if (username == null || username.isEmpty) {
      return 'U';
    }
    if (username.length == 1) {
      return username.toUpperCase();
    }
    return username.substring(0, 2).toUpperCase();
  }

  Future<void> _showMenu(BuildContext context, WidgetRef ref) async {
    final mine = ref.read(currentUserProvider)?.id == post.userId;
    final username = post.username ?? '';
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.voidBlack,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (mine)
              ListTile(
                leading: const Icon(Icons.delete_outline, color: AppColors.errorFlare),
                title: const Text('Eliminar publicación'),
                onTap: () => Navigator.pop(ctx, 'delete'),
              )
            else ...[
              ListTile(
                leading: const Icon(Icons.flag_outlined, color: AppColors.errorFlare),
                title: const Text('Reportar publicación'),
                onTap: () => Navigator.pop(ctx, 'report'),
              ),
              if (username.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.block, color: AppColors.textSecondary),
                  title: Text('Bloquear a @$username'),
                  onTap: () => Navigator.pop(ctx, 'block'),
                ),
            ],
          ],
        ),
      ),
    );
    if (action == null || !context.mounted) return;

    switch (action) {
      case 'report':
        await showReportSheet(context, ref, postId: post.id);
      case 'block':
        await confirmBlock(context, ref, userId: post.userId, username: username);
      case 'delete':
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: AppColors.darkMatter,
            title: const Text('¿Eliminar la publicación?'),
            content: const Text('Dejará de verse en Nexus.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: TextButton.styleFrom(foregroundColor: AppColors.errorFlare),
                child: const Text('Eliminar'),
              ),
            ],
          ),
        );
        if (ok != true || !context.mounted) return;
        try {
          await ref.read(feedRemoteDataSourceProvider).deletePost(post.id);
          if (ref.read(feedControllerProvider.exists)) {
            ref.read(feedControllerProvider.notifier).removeWhere((p) => p.id == post.id);
          }
          if (ref.read(userPostsProvider(post.userId).exists)) {
            ref.read(userPostsProvider(post.userId).notifier).removeWhere((p) => p.id == post.id);
          }
          if (context.mounted) showMessage(context, 'Publicación eliminada.');
        } catch (e) {
          if (context.mounted) showError(context, e);
        }
    }
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    this.color,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space8,
          vertical: AppDimensions.space8,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: AppDimensions.iconMedium,
              color: color ?? AppColors.textSecondary,
            ),
            const SizedBox(width: AppDimensions.space4),
            Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                color: color ?? AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
