import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';

/// Entrada a las secciones de Nexus que no son una pestaña propia.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const _items = <_ExploreItem>[
    _ExploreItem(
      icon: Icons.auto_awesome,
      title: 'Para ti',
      subtitle: 'Publicaciones del último día elegidas según tu tono',
      route: '/for-you',
      color: Color(0xFF7C4DFF),
    ),
    _ExploreItem(
      icon: Icons.near_me,
      title: 'Cerca de ti',
      subtitle: 'Publicaciones a tu alrededor, por capas y en realidad aumentada',
      route: '/layers',
      color: AppColors.nexusBlue,
    ),
    _ExploreItem(
      icon: Icons.hub_outlined,
      title: 'Red',
      subtitle: 'Quién influye más, tus conexiones y el mapa de comunidades',
      route: '/network',
      color: Color(0xFF00FF85),
    ),
    _ExploreItem(
      icon: Icons.cloud,
      title: 'Sueños',
      subtitle: 'Proyectos en grupo: crea uno o súmate',
      route: '/dreams',
      color: Color(0xFFB026FF),
    ),
    _ExploreItem(
      icon: Icons.emoji_events,
      title: 'Desafíos',
      subtitle: 'Retos de la comunidad para ganar karma',
      route: '/challenges',
      color: Color(0xFFFF9500),
    ),
    _ExploreItem(
      icon: Icons.graphic_eq,
      title: 'Vibras',
      subtitle: 'Tu energía y la de la comunidad',
      route: '/vibes',
      color: Color(0xFFFF006E),
    ),
    _ExploreItem(
      icon: Icons.verified_user,
      title: 'Verificar contenido',
      subtitle: 'Escanea un código y comprueba de dónde viene',
      route: '/verify',
      color: AppColors.karmaVerified,
    ),
    _ExploreItem(
      icon: Icons.record_voice_over,
      title: 'Tu voz',
      subtitle: 'Crea tu voz y escucha textos leídos por ella',
      route: '/voice-cloning',
      color: Color(0xFF00D9FF),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(title: const Text('Explorar')),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppDimensions.space16),
        itemCount: _items.length,
        separatorBuilder: (_, _) =>
            const SizedBox(height: AppDimensions.space12),
        itemBuilder: (context, i) {
          final item = _items[i];
          return Material(
            color: AppColors.darkMatter,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              onTap: () => context.push(item.route),
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.space16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.space12),
                      decoration: BoxDecoration(
                        color: item.color.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(item.icon, color: item.color),
                    ),
                    const SizedBox(width: AppDimensions.space16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: AppTypography.titleMedium
                                .copyWith(color: AppColors.textPrimary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            style: AppTypography.bodySmall
                                .copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right,
                        color: AppColors.textTertiary),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ExploreItem {
  const _ExploreItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.route,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String route;
  final Color color;
}
