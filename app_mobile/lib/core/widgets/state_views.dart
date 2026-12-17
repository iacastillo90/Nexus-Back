import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../network/api_error.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_typography.dart';

/// Texto legible de un error para mostrarlo al usuario.
String friendlyError(Object error) {
  final text = error.toString().replaceFirst(RegExp(r'^(Exception|ApiException): ?'), '').trim();
  return text.isEmpty ? 'Algo salió mal. Inténtalo de nuevo.' : text;
}

/// Pantalla vacía con icono, título y texto opcional.
class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: AppColors.textTertiary),
            const SizedBox(height: AppDimensions.space16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.titleMedium.copyWith(color: AppColors.textSecondary),
            ),
            if (message != null) ...[
              const SizedBox(height: AppDimensions.space8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary),
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: AppDimensions.space16),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Error con botón para reintentar.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, this.onRetry});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return EmptyView(
      icon: Icons.cloud_off_outlined,
      title: 'No se pudo cargar',
      message: friendlyError(error),
      action: onRetry == null
          ? null
          : OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
    );
  }
}

/// Indicador de carga centrado.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.nexusBlue),
    );
  }
}

/// Muestra un aviso breve en la parte inferior.
void showMessage(BuildContext context, String text, {bool isError = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(text),
      backgroundColor: isError ? AppColors.errorFlare : AppColors.darkMatter,
    ));
}

/// Muestra el error de una acción. Si la acción es de Nexus Premium, ofrece
/// ver los planes.
void showError(BuildContext context, Object error) {
  if (error is ApiException && error.needsPremium) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(error.message),
        backgroundColor: AppColors.darkMatter,
        action: SnackBarAction(
          label: 'Ver Premium',
          onPressed: () => context.push('/premium'),
        ),
      ));
    return;
  }
  showMessage(context, friendlyError(error), isError: true);
}
