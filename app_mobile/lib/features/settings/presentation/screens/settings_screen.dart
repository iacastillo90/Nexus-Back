import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/config/app_config.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final role = user?.role;
    final canModerate = role == 'admin' || role == 'moderator';
    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: const Text('Ajustes'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader('CUENTA'),
          if (user != null && !user.isVerified)
            _buildSettingsTile(
              context,
              icon: Icons.mark_email_unread_outlined,
              title: 'Verifica tu correo',
              subtitle: 'Te enviamos un enlace a ${user.email}',
              iconColor: AppColors.warningPulse,
              onTap: () => context.push('/profile/settings/account'),
            ),
          _buildSettingsTile(
            context,
            icon: Icons.person_outline,
            title: 'Editar perfil',
            onTap: () => context.push('/profile/edit'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.bookmark_border,
            title: 'Guardados',
            subtitle: 'Las publicaciones que guardaste',
            onTap: () => context.push('/saved'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.lock_outline,
            title: 'Cuenta y seguridad',
            subtitle: 'Contraseña, sesiones y baja de la cuenta',
            onTap: () => context.push('/profile/settings/account'),
          ),

          const SizedBox(height: 24),

          _buildSectionHeader('NEXUS'),
          _buildSettingsTile(
            context,
            icon: Icons.qr_code_scanner,
            title: 'Verificar contenido',
            subtitle: 'Comprueba el origen de una publicación',
            iconColor: AppColors.karmaVerified,
            onTap: () => context.push('/verify'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.workspace_premium_outlined,
            title: 'Nexus Premium',
            subtitle: 'Más funciones y sin límites diarios',
            iconColor: AppColors.karmaVerified,
            onTap: () => context.push('/premium'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.notifications_outlined,
            title: 'Notificaciones',
            onTap: () => context.push('/notifications'),
          ),

          if (AppConfig.supportEmail.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildSectionHeader('AYUDA'),
            _buildSettingsTile(
              context,
              icon: Icons.support_agent_outlined,
              title: 'Contacto y soporte',
              subtitle: 'Escríbenos para reportar un problema o ejercer tus derechos',
              onTap: () => _open('mailto:${AppConfig.supportEmail}'),
            ),
          ],

          if (AppConfig.termsUrl.isNotEmpty || AppConfig.privacyUrl.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildSectionHeader('LEGAL'),
            if (AppConfig.termsUrl.isNotEmpty)
              _buildSettingsTile(
                context,
                icon: Icons.description_outlined,
                title: 'Términos de uso',
                onTap: () => _open(AppConfig.termsUrl),
              ),
            if (AppConfig.privacyUrl.isNotEmpty)
              _buildSettingsTile(
                context,
                icon: Icons.privacy_tip_outlined,
                title: 'Política de privacidad',
                onTap: () => _open(AppConfig.privacyUrl),
              ),
            if (AppConfig.communityUrl.isNotEmpty)
              _buildSettingsTile(
                context,
                icon: Icons.groups_outlined,
                title: 'Normas de la comunidad',
                onTap: () => _open(AppConfig.communityUrl),
              ),
          ],

          if (canModerate) ...[
            const SizedBox(height: 24),
            _buildSectionHeader('ADMINISTRACIÓN'),
            _buildSettingsTile(
              context,
              icon: Icons.shield_outlined,
              title: 'Moderación',
              subtitle: 'Reportes de publicaciones y cuentas',
              iconColor: AppColors.warningPulse,
              onTap: () => context.push('/profile/settings/moderation'),
            ),
          ],

          const SizedBox(height: 48),

          // Logout
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton(
              onPressed: () {
                ref.read(authControllerProvider.notifier).logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.errorFlare.withValues(alpha: 0.1),
                foregroundColor: AppColors.errorFlare,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.errorFlare),
                ),
              ),
              child: const Text('Cerrar sesión'),
            ),
          ),
          
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Nexus 1.0.0',
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _open(String url) =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(
        title,
        style: AppTypography.labelSmall.copyWith(
          color: AppColors.textTertiary,
          letterSpacing: 1.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    Color? iconColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (iconColor ?? Colors.white).withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: iconColor ?? Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: AppTypography.bodyMedium.copyWith(color: Colors.white),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
              )
            : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textTertiary),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
