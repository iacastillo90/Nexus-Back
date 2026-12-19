import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/config/app_config.dart';
import '../../../core/network/dio_provider.dart';
import '../../../core/widgets/nexus_button.dart';
import '../../../core/widgets/state_views.dart';
import '../../auth/presentation/providers/auth_providers.dart';
import '../services/revenuecat_service.dart';

/// Planes que la tienda ofrece ahora (RevenueCat). Vacío si las compras no
/// están configuradas en esta versión de la app.
final premiumPackagesProvider = FutureProvider.autoDispose<List<Package>>((ref) async {
  final offerings = await RevenueCatService().getOfferings();
  return offerings?.current?.availablePackages ?? const [];
});

/// Estado de la suscripción según el servidor.
class PremiumStatus {
  const PremiumStatus({required this.isPremium, this.expiresAt});
  final bool isPremium;
  final DateTime? expiresAt;
}

final premiumStatusProvider = FutureProvider.autoDispose<PremiumStatus>((ref) async {
  final res = await ref.watch(networkDioProvider).get('/payments/status');
  final data = res.data is Map ? res.data as Map : const {};
  return PremiumStatus(
    isPremium: data['isPremium'] == true,
    expiresAt: DateTime.tryParse('${data['expiresAt']}')?.toLocal(),
  );
});

/// Qué incluye Nexus Premium y cómo suscribirse.
class PremiumScreen extends ConsumerStatefulWidget {
  const PremiumScreen({super.key});

  @override
  ConsumerState<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends ConsumerState<PremiumScreen> {
  bool _busy = false;

  static const _benefits = <(IconData, String, String)>[
    (Icons.record_voice_over, 'Tu voz', 'Crea tu voz digital y escucha tus publicaciones con ella.'),
    (Icons.auto_awesome, 'Más IA', 'Hasta 500 ayudas de escritura al día en lugar de 30.'),
    (Icons.search, 'Búsqueda por significado', 'Hasta 1000 búsquedas al día en lugar de 10.'),
    (Icons.reply_all, 'Respuestas automáticas', 'Echo puede sugerir respuestas por ti.'),
  ];

  Future<void> _afterPurchase(CustomerInfo? info, {required bool restoring}) async {
    if (!mounted) return;
    final active = info?.entitlements.active.isNotEmpty ?? false;
    if (!active) {
      showMessage(
        context,
        restoring
            ? 'No encontramos compras anteriores con esta cuenta de la tienda.'
            : 'La compra no se completó.',
        isError: true,
      );
      return;
    }
    // La tienda avisa al servidor por su cuenta; puede tardar unos segundos.
    showMessage(context, 'Listo. Estamos activando tu Premium.');
    for (var i = 0; i < 5; i++) {
      final user = await ref.read(authControllerProvider.notifier).refreshUser();
      if (user?.isPremium ?? false) break;
      await Future<void>.delayed(const Duration(seconds: 2));
    }
    ref.invalidate(premiumStatusProvider);
    if (mounted && (ref.read(authControllerProvider).value?.isPremium ?? false)) {
      showMessage(context, 'Ya tienes Nexus Premium.');
    }
  }

  Future<void> _buy(Package package) async {
    setState(() => _busy = true);
    try {
      final info = await RevenueCatService().purchasePackage(package);
      await _afterPurchase(info, restoring: false);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    setState(() => _busy = true);
    try {
      final info = await RevenueCatService().restorePurchases();
      await _afterPurchase(info, restoring: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPremium = ref.watch(authControllerProvider).value?.isPremium ?? false;
    final packages = ref.watch(premiumPackagesProvider);
    final status = ref.watch(premiumStatusProvider).value;
    final loc = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Nexus Premium')),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.space16),
        children: [
          Text(
            isPremium ? 'Ya tienes Premium' : 'Haz más con Nexus',
            style: AppTypography.headlineMedium,
          ),
          if (status != null && status.isPremium)
            Padding(
              padding: const EdgeInsets.only(top: AppDimensions.space8),
              child: Text(
                status.expiresAt != null
                    ? 'Activo hasta el ${loc.formatMediumDate(status.expiresAt!)}. Se renueva solo si no lo cancelas en la tienda.'
                    : 'Activo.',
                style: AppTypography.bodyMedium.copyWith(color: AppColors.karmaVerified),
              ),
            ),
          const SizedBox(height: AppDimensions.space16),
          for (final (icon, title, text) in _benefits)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(icon, color: AppColors.nexusBlue),
              title: Text(title, style: AppTypography.titleMedium),
              subtitle: Text(text, style: AppTypography.bodyMedium),
            ),
          const SizedBox(height: AppDimensions.space24),
          if (!isPremium)
            packages.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => const _Unavailable(),
              data: (list) => list.isEmpty
                  ? const _Unavailable()
                  : Column(
                      children: [
                        for (final package in list)
                          Padding(
                            padding: const EdgeInsets.only(bottom: AppDimensions.space12),
                            child: NexusButton(
                              text: '${_periodName(package)} · ${package.storeProduct.priceString}',
                              isLoading: _busy,
                              onPressed: _busy ? null : () => _buy(package),
                            ),
                          ),
                      ],
                    ),
            ),
          const SizedBox(height: AppDimensions.space8),
          TextButton(
            onPressed: _busy ? null : _restore,
            child: const Text('Restaurar compras'),
          ),
          const SizedBox(height: AppDimensions.space16),
          Text(
            'La suscripción se renueva sola al final de cada período, al mismo '
            'precio, hasta que la canceles. Puedes cancelarla cuando quieras en '
            'los ajustes de tu cuenta de Google Play o del App Store, y sigue '
            'activa hasta el final del período pagado. Como el servicio empieza '
            'apenas pagas, la suscripción no tiene derecho a retracto (art. 3 bis, '
            'Ley 19.496). Esto no afecta tus demás derechos ni los reembolsos de la tienda.',
            style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
          ),
          const SizedBox(height: AppDimensions.space8),
          Wrap(
            spacing: AppDimensions.space16,
            children: [
              if (AppConfig.termsUrl.isNotEmpty)
                _Link('Términos', AppConfig.termsUrl),
              if (AppConfig.privacyUrl.isNotEmpty)
                _Link('Privacidad', AppConfig.privacyUrl),
            ],
          ),
        ],
      ),
    );
  }

  static String _periodName(Package package) => switch (package.packageType) {
        PackageType.monthly => 'Mensual',
        PackageType.annual => 'Anual',
        PackageType.weekly => 'Semanal',
        PackageType.sixMonth => 'Seis meses',
        PackageType.threeMonth => 'Tres meses',
        PackageType.twoMonth => 'Dos meses',
        PackageType.lifetime => 'Para siempre',
        _ => package.storeProduct.title,
      };
}

class _Unavailable extends StatelessWidget {
  const _Unavailable();

  @override
  Widget build(BuildContext context) => Text(
        'Las suscripciones todavía no están disponibles en esta versión.',
        style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary),
      );
}

class _Link extends StatelessWidget {
  const _Link(this.label, this.url);

  final String label;
  final String url;

  @override
  Widget build(BuildContext context) => TextButton(
        onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
        child: Text(label),
      );
}
