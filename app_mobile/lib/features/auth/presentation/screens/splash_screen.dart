import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/security/app_lock.dart';
import '../providers/auth_providers.dart';

/// Pantalla de inicio: espera a saber si hay sesión y decide a dónde ir.
///
/// Con sesión pide huella o rostro si el usuario activó el bloqueo; sin sesión
/// muestra la bienvenida la primera vez y el inicio de sesión después.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _controller.forward();

    _decide();
  }

  bool _locked = false;

  Future<void> _decide() async {
    final minimum = Future<void>.delayed(const Duration(milliseconds: 900));
    Object? user;
    try {
      user = await ref.read(authControllerProvider.future);
    } catch (_) {
      user = null;
    }
    final prefs = ref.read(devicePrefsProvider);
    await minimum;
    if (!mounted) return;

    if (user != null) {
      final locked = await prefs.appLockEnabled();
      if (!mounted) return;
      if (locked) {
        await _unlock();
      } else {
        context.go('/home');
      }
      return;
    }
    final seen = await prefs.onboardingSeen();
    if (!mounted) return;
    context.go(seen ? '/auth/login' : '/onboarding');
  }

  Future<void> _unlock() async {
    final ok = await ref.read(authControllerProvider.notifier).verifyBiometric();
    if (!mounted) return;
    if (ok) {
      context.go('/home');
    } else {
      setState(() => _locked = true);
    }
  }

  Future<void> _signOut() async {
    await ref.read(authControllerProvider.notifier).logout();
    if (mounted) context.go('/auth/login');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _fadeAnimation.value,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo with neon glow
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: AppColors.neonGlow,
                          color: AppColors.darkMatter,
                        ),
                        child: const Icon(
                          Icons.hub,
                          size: 80,
                          color: AppColors.nexusBlue,
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Title with shader gradient
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            AppColors.nexusBlue,
                            AppColors.cyberPurple,
                          ],
                        ).createShader(bounds),
                        child: Text(
                          'NEXUS',
                          style: AppTypography.displayLarge.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Consciencia Digital',
                        style: AppTypography.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                          letterSpacing: 2,
                        ),
                      ),
                      if (_locked) ...[
                        const SizedBox(height: 40),
                        Text(
                          'Nexus está bloqueado',
                          style: AppTypography.titleMedium
                              .copyWith(color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _unlock,
                          icon: const Icon(Icons.fingerprint),
                          label: const Text('Desbloquear'),
                        ),
                        TextButton(
                          onPressed: _signOut,
                          child: const Text('Cerrar sesión'),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
