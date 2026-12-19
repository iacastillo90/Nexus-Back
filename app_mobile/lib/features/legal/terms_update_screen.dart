import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_typography.dart';
import '../../core/config/app_config.dart';
import '../../core/network/api_error.dart';
import '../../core/network/dio_provider.dart';
import '../../core/widgets/state_views.dart';
import '../../core/widgets/widgets.dart';
import '../auth/presentation/providers/auth_providers.dart';

/// Aparece cuando cambiaron los términos o la privacidad desde la última vez
/// que la persona los aceptó. Para seguir usando Nexus tiene que aceptarlos;
/// si no quiere, puede cerrar sesión (y borrar su cuenta desde Ajustes).
class TermsUpdateScreen extends ConsumerStatefulWidget {
  const TermsUpdateScreen({super.key});

  @override
  ConsumerState<TermsUpdateScreen> createState() => _TermsUpdateScreenState();
}

class _TermsUpdateScreenState extends ConsumerState<TermsUpdateScreen> {
  bool _busy = false;

  Future<void> _accept() async {
    final version = ref.read(currentUserProvider)?.termsVersionCurrent;
    if (version == null) return;
    setState(() => _busy = true);
    try {
      await ref.read(networkDioProvider).post('/auth/accept-terms', data: {'version': version});
      await ref.read(authControllerProvider.notifier).refreshUser();
    } on DioException catch (e) {
      if (mounted) showError(context, ApiException.fromDio(e));
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(String url) => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    final links = <(String, String)>[
      ('Términos y condiciones', AppConfig.termsUrl),
      ('Política de privacidad', AppConfig.privacyUrl),
      ('Normas de la comunidad', AppConfig.communityUrl),
    ].where((l) => l.$2.isNotEmpty);

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.voidBlack,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(AppDimensions.space24),
            children: [
              const SizedBox(height: AppDimensions.space32),
              const Icon(Icons.policy_outlined, size: 48, color: AppColors.nexusBlue),
              const SizedBox(height: AppDimensions.space16),
              Text(
                'Actualizamos nuestros términos',
                textAlign: TextAlign.center,
                style: AppTypography.headlineSmall.copyWith(color: AppColors.textPrimary),
              ),
              const SizedBox(height: AppDimensions.space12),
              Text(
                'Para seguir usando Nexus, revisa y acepta la versión nueva. '
                'Si no estás de acuerdo, puedes cerrar sesión y borrar tu cuenta desde Ajustes.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: AppDimensions.space24),
              for (final (label, url) in links)
                ListTile(
                  leading: const Icon(Icons.open_in_new, color: AppColors.nexusBlue),
                  title: Text(label),
                  onTap: () => _open(url),
                ),
              const SizedBox(height: AppDimensions.space24),
              NexusButton(
                text: 'Acepto',
                isLoading: _busy,
                onPressed: _busy ? null : _accept,
              ),
              const SizedBox(height: AppDimensions.space8),
              TextButton(
                onPressed: _busy ? null : () => ref.read(authControllerProvider.notifier).logout(),
                child: const Text('Cerrar sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
