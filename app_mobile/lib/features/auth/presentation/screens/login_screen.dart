import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/utils/validators.dart';
import '../providers/auth_providers.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../core/network/dio_provider.dart';

/// 🔐 **Pantalla de Inicio de Sesión**
///
/// Punto de entrada principal para usuarios existentes.
/// Implementa diseño Cyberpunk con gradientes y efectos de neón.
///
/// **Características:**
/// - Validación de formulario (Email/Password).
/// - Integración con [AuthController] para lógica de negocio.
/// - Navegación a Registro y Recuperación de contraseña.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// 🚀 **Manejo de Login**
  ///
  /// Valida inputs y llama al controlador.
  /// Muestra SnackBar con feedback (éxito/error).
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    await ref.read(authControllerProvider.notifier).login(email, password);

    if (!mounted) return;

    final authState = ref.read(authControllerProvider);

    authState.whenOrNull(
      data: (user) {
        if (user != null) context.go('/home');
      },
      error: (error, _) => showMessage(context, friendlyError(error), isError: true),
    );
  }

  /// Pide el correo y envía el enlace para elegir una contraseña nueva.
  Future<void> _forgotPassword() async {
    final controller = TextEditingController(text: _emailController.text.trim());
    final email = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Recuperar contraseña'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Te enviaremos un enlace para elegir una contraseña nueva. '
              'Vence en 15 minutos.',
            ),
            const SizedBox(height: AppDimensions.space16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(labelText: 'Correo'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Enviar enlace'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (email == null || !mounted) return;
    if (Validators.email(email) != null) {
      showMessage(context, 'Escribe un correo válido.', isError: true);
      return;
    }
    try {
      await ref
          .read(networkDioProvider)
          .post('/auth/recover-password', data: {'email': email});
      if (!mounted) return;
      showMessage(
        context,
        'Si ese correo tiene una cuenta, te llegará el enlace en unos minutos.',
      );
    } catch (e) {
      if (mounted) showMessage(context, friendlyError(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.voidBlack,
              AppColors.deepSpace,
              AppColors.darkMatter,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.space24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AppDimensions.space64),

                  // Logo with neon glow
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: AppColors.neonGlow,
                        color: AppColors.darkMatter,
                      ),
                      child: const Icon(
                        Icons.hub,
                        size: 56,
                        color: AppColors.nexusBlue,
                      ),
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space32),

                  // Title with shader gradient
                  Center(
                    child: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [
                          AppColors.nexusBlue,
                          AppColors.cyberPurple,
                        ],
                      ).createShader(bounds),
                      child: Text(
                        'Hola de nuevo',
                        style: AppTypography.displaySmall.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space8),

                  Center(
                    child: Text(
                      'Inicia sesión para continuar',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space48),

                  // Email Field
                  NexusTextField(
                    controller: _emailController,
                    labelText: 'Correo',
                    hintText: 'tu@correo.com',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                    validator: Validators.email,
                  ),

                  const SizedBox(height: AppDimensions.space16),

                  // Password Field
                  NexusTextField(
                    controller: _passwordController,
                    labelText: 'Contraseña',
                    hintText: 'Tu contraseña',
                    obscureText: _obscurePassword,
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Escribe tu contraseña' : null,
                  ),

                  const SizedBox(height: AppDimensions.space16),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: isLoading ? null : _forgotPassword,
                      child: Text(
                        '¿Olvidaste tu contraseña?',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.nexusBlue,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space32),

                  // Login Button
                  NexusButton(
                    text: 'Iniciar sesión',
                    onPressed: isLoading ? null : _handleLogin,
                    isLoading: isLoading,
                    width: double.infinity,
                  ),

                  const SizedBox(height: AppDimensions.space32),

                  const SizedBox(height: AppDimensions.space48),

                  // Divider
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.space16,
                        ),
                        child: Text(
                          'O',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.space24),

                  // Register Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '¿No tienes cuenta? ',
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.push('/auth/register');
                              },
                        child: Text(
                          'Crear cuenta',
                          style: AppTypography.labelMedium.copyWith(
                            color: AppColors.nexusBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
