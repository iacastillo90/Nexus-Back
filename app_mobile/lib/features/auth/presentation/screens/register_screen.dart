import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/utils/validators.dart';
import '../providers/auth_providers.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../core/config/app_config.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/gestures.dart';
import '../widgets/password_strength_indicator.dart';

/// Register screen with cyberpunk design
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;
  final _termsTap = TapGestureRecognizer();
  final _privacyTap = TapGestureRecognizer();

  TextSpan _link(String text, String url, TapGestureRecognizer recognizer) {
    if (url.isEmpty) return TextSpan(text: text);
    recognizer.onTap = () => launchUrl(
          Uri.parse(url),
          mode: LaunchMode.externalApplication,
        );
    return TextSpan(
      text: text,
      recognizer: recognizer,
      style: AppTypography.labelSmall.copyWith(
        color: AppColors.nexusBlue,
        decoration: TextDecoration.underline,
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Repite tu contraseña';
    }
    if (value != _passwordController.text) {
      return 'Las contraseñas no coinciden';
    }
    return null;
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_acceptTerms) {
      showMessage(context,
          'Para crear tu cuenta, acepta los Términos y la Política de privacidad.',
          isError: true);
      return;
    }

    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    await ref.read(authControllerProvider.notifier).register(
          username: username,
          email: email,
          password: password,
        );

    if (!mounted) return;

    final authState = ref.read(authControllerProvider);

    if (authState.hasError) {
      showMessage(context, friendlyError(authState.error!), isError: true);
    } else if (authState.value != null) {
      showMessage(context, 'Cuenta creada. Te enviamos un correo para verificarla.');
      context.go('/home');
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
                  const SizedBox(height: AppDimensions.space32),

                  // Back button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.textPrimary,
                      ),
                      onPressed: isLoading
                          ? null
                          : () {
                              GoRouter.of(context).pop();
                            },
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space16),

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
                        'Únete a Nexus',
                        style: AppTypography.displaySmall.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space8),

                  Center(
                    child: Text(
                      'Crea tu cuenta en un minuto',
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space48),

                  // Username Field
                  NexusTextField(
                    controller: _usernameController,
                    labelText: 'Nombre de usuario',
                    hintText: 'Así te verán los demás',
                    prefixIcon: const Icon(Icons.person_outline),
                    validator: Validators.username,
                    maxLength: 30,
                    autofillHints: const [AutofillHints.newUsername],
                    textInputAction: TextInputAction.next,
                  ),

                  const SizedBox(height: AppDimensions.space16),

                  // Email Field
                  NexusTextField(
                    controller: _emailController,
                    labelText: 'Correo',
                    hintText: 'tu@correo.com',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                    validator: Validators.email,
                    autofillHints: const [AutofillHints.email],
                    textInputAction: TextInputAction.next,
                  ),

                  const SizedBox(height: AppDimensions.space16),

                  // Password Field
                  NexusTextField(
                    controller: _passwordController,
                    labelText: 'Contraseña',
                    hintText: 'Al menos 8 caracteres',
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
                    validator: Validators.password,
                    maxLength: 128,
                    autofillHints: const [AutofillHints.newPassword],
                    textInputAction: TextInputAction.next,
                    onChanged: (_) => setState(() {}), // Rebuild for strength indicator
                  ),

                  // Password Strength Indicator
                  PasswordStrengthIndicator(
                    password: _passwordController.text,
                  ),

                  const SizedBox(height: AppDimensions.space16),

                  // Confirm Password Field
                  NexusTextField(
                    controller: _confirmPasswordController,
                    labelText: 'Repite la contraseña',
                    hintText: 'La misma contraseña',
                    obscureText: _obscureConfirmPassword,
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                    ),
                    validator: _validateConfirmPassword,
                    maxLength: 128,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _handleRegister(),
                  ),

                  const SizedBox(height: AppDimensions.space24),

                  // Terms & Conditions
                  Row(
                    children: [
                      Checkbox(
                        value: _acceptTerms,
                        onChanged: isLoading
                            ? null
                            : (value) {
                                setState(() {
                                  _acceptTerms = value ?? false;
                                });
                              },
                        activeColor: AppColors.nexusBlue,
                      ),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: 'Tengo ${AppConfig.minAge} años o más y acepto los ',
                            style: AppTypography.bodySmall,
                            children: [
                              _link('Términos', AppConfig.termsUrl, _termsTap),
                              const TextSpan(text: ' y la '),
                              _link('Política de privacidad',
                                  AppConfig.privacyUrl, _privacyTap),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppDimensions.space32),

                  // Register Button
                  NexusButton(
                    text: 'Crear cuenta',
                    onPressed: isLoading ? null : _handleRegister,
                    isLoading: isLoading,
                    width: double.infinity,
                  ),

                  const SizedBox(height: AppDimensions.space48),

                  // Login Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '¿Ya tienes cuenta? ',
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                GoRouter.of(context).pop();
                              },
                        child: Text(
                          'Iniciar sesión',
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
