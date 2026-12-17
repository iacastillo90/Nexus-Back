import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../feed/presentation/widgets/karma_ring_avatar.dart';

/// 🖼️ **Encabezado de Perfil (Widget)**
///
/// Componente visual superior de la pantalla de perfil.
///
/// **Elementos:**
/// - Imagen de portada (Cover).
/// - Avatar con anillo de Karma superpuesto.
/// - Información básica (Nombre, Bio, Ubicación).
/// - Botón de acción principal (Editar/Seguir).
class ProfileHeader extends StatelessWidget {
  final String? coverImage;
  final String? avatar;
  final String username;
  final String? bio;
  final String? location;
  final String memberSince;
  final double karmaScore;
  final bool isCurrentUser;
  final bool isFollowing;
  final VoidCallback? onEditProfile;
  final VoidCallback? onToggleFollow;
  final VoidCallback? onMessage;
  final VoidCallback? onAvatarTap;
  final String? displayName;
  final String? website;

  const ProfileHeader({
    super.key,
    this.coverImage,
    this.avatar,
    required this.username,
    this.bio,
    this.location,
    required this.memberSince,
    required this.karmaScore,
    this.isCurrentUser = false,
    this.isFollowing = false,
    this.onEditProfile,
    this.onToggleFollow,
    this.onMessage,
    this.onAvatarTap,
    this.displayName,
    this.website,
  });

  String get _initials {
    final name = username.trim();
    if (name.isEmpty) return '?';
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Cover image
        Stack(
          children: [
            // Cover
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: coverImage == null
                    ? const LinearGradient(
                        colors: [
                          AppColors.nexusBlue,
                          AppColors.cyberPurple,
                        ],
                      )
                    : null,
              ),
              child: coverImage != null
                  ? CachedNetworkImage(
                      imageUrl: coverImage!,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.nexusBlue,
                              AppColors.cyberPurple,
                            ],
                          ),
                        ),
                      ),
                    )
                  : null,
            ),

            // Avatar
            Positioned(
              bottom: -40,
              left: AppDimensions.space16,
              child: Semantics(
                button: onAvatarTap != null,
                label: 'Karma de $username',
                child: GestureDetector(
                  onTap: onAvatarTap,
                  child: KarmaRingAvatar(
                    imageUrl: avatar,
                    initials: _initials,
                    size: 100,
                    karmaScore: karmaScore,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 50),

        // User info
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName ?? username,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.headlineSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (displayName != null && displayName != username)
                          Text(
                            '@$username',
                            style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
                          ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: AppColors.textTertiary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'En Nexus hace $memberSince',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Action button
                  if (isCurrentUser)
                    OutlinedButton.icon(
                      onPressed: onEditProfile,
                      icon: const Icon(Icons.edit, size: 16),
                      label: const Text('Editar'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.nexusBlue,
                        side: const BorderSide(color: AppColors.nexusBlue),
                      ),
                    )
                  else ...[
                    if (onMessage != null)
                      IconButton(
                        tooltip: 'Enviar mensaje',
                        onPressed: onMessage,
                        icon: const Icon(Icons.chat_bubble_outline, color: AppColors.nexusBlue),
                      ),
                    ElevatedButton(
                      onPressed: onToggleFollow,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isFollowing
                            ? AppColors.carbonFiber
                            : AppColors.nexusBlue,
                      ),
                      child: Text(isFollowing ? 'Siguiendo' : 'Seguir'),
                    ),
                  ],
                ],
              ),

              if (bio != null && bio!.isNotEmpty) ...[
                const SizedBox(height: AppDimensions.space12),
                Text(
                  bio!,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],

              if (website != null && website!.isNotEmpty) ...[
                const SizedBox(height: AppDimensions.space8),
                Row(
                  children: [
                    const Icon(Icons.link, size: 16, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        website!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodySmall.copyWith(color: AppColors.textLink),
                      ),
                    ),
                  ],
                ),
              ],

              if (location != null && location!.isNotEmpty) ...[
                const SizedBox(height: AppDimensions.space8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 16,
                      color: AppColors.textTertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      location!,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
