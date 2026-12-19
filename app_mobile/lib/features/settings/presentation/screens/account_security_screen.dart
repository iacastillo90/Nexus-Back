import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/account_datasource.dart';
import '../../../../core/security/app_lock.dart';

/// Contraseña, sesiones abiertas y baja de la cuenta.
class AccountSecurityScreen extends ConsumerStatefulWidget {
  const AccountSecurityScreen({super.key});

  @override
  ConsumerState<AccountSecurityScreen> createState() =>
      _AccountSecurityScreenState();
}

class _AccountSecurityScreenState extends ConsumerState<AccountSecurityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _next = TextEditingController();
  final _repeat = TextEditingController();
  bool _saving = false;
  bool _busy = false;
  bool _show = false;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _repeat.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    try {
      await ref.read(accountDataSourceProvider).changePassword(
            email: user.email,
            currentPassword: _current.text,
            newPassword: _next.text,
          );
      _current.clear();
      _next.clear();
      _repeat.clear();
      if (mounted) {
        showMessage(context,
            'Contraseña actualizada. Cerramos tu sesión en los demás dispositivos.');
      }
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<bool> _confirm({
    required String title,
    required String message,
    required String action,
    bool danger = false,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkMatter,
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: danger
                ? TextButton.styleFrom(foregroundColor: AppColors.errorFlare)
                : null,
            child: Text(action),
          ),
        ],
      ),
    );
    return ok == true;
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
      // El servidor ya cerró la sesión: se borra también en el teléfono.
      await ref.read(authControllerProvider.notifier).logout();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _logoutEverywhere() async {
    final ok = await _confirm(
      title: 'Cerrar todas las sesiones',
      message:
          'Saldrás de Nexus en todos tus dispositivos, también en este.',
      action: 'Cerrar sesiones',
    );
    if (!ok) return;
    await _run(() => ref.read(accountDataSourceProvider).logoutEverywhere());
  }

  Future<void> _deleteAccount() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final ok = await _confirm(
      title: 'Eliminar tu cuenta',
      message: 'Se borrarán para siempre tu perfil, tus publicaciones, '
          'comentarios y mensajes, y se cerrarán todas tus sesiones. '
          'No se puede deshacer. Si tienes Premium, cancela la suscripción '
          'en la tienda de tu teléfono.',
      action: 'Eliminar cuenta',
      danger: true,
    );
    if (!ok) return;
    await _run(() => ref.read(accountDataSourceProvider).deleteAccount(user.id));
  }

  String? _required(String? v) =>
      (v == null || v.isEmpty) ? 'Este campo es obligatorio' : null;

  @override
  Widget build(BuildContext context) {
    final eye = IconButton(
      tooltip: _show ? 'Ocultar' : 'Mostrar',
      icon: Icon(_show ? Icons.visibility_off : Icons.visibility),
      onPressed: () => setState(() => _show = !_show),
    );

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: const Text('Cuenta y seguridad'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: AbsorbPointer(
        absorbing: _busy,
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.space16),
          children: [
            _Section('CORREO'),
            const EmailSection(),
            const SizedBox(height: AppDimensions.space32),
            _Section('CAMBIAR CONTRASEÑA'),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _current,
                    obscureText: !_show,
                    autofillHints: const [AutofillHints.password],
                    decoration: InputDecoration(
                      labelText: 'Contraseña actual',
                      suffixIcon: eye,
                    ),
                    validator: _required,
                  ),
                  const SizedBox(height: AppDimensions.space12),
                  TextFormField(
                    controller: _next,
                    obscureText: !_show,
                    autofillHints: const [AutofillHints.newPassword],
                    decoration: const InputDecoration(
                      labelText: 'Contraseña nueva',
                      helperText: 'Al menos 8 caracteres',
                    ),
                    validator: (v) {
                      if (v == null || v.length < 8) {
                        return 'Usa al menos 8 caracteres';
                      }
                      if (v.length > 128) return 'Es demasiado larga';
                      if (v == _current.text) {
                        return 'Debe ser distinta de la actual';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppDimensions.space12),
                  TextFormField(
                    controller: _repeat,
                    obscureText: !_show,
                    decoration: const InputDecoration(
                      labelText: 'Repite la contraseña nueva',
                    ),
                    validator: (v) =>
                        v != _next.text ? 'Las contraseñas no coinciden' : null,
                    onFieldSubmitted: (_) => _changePassword(),
                  ),
                  const SizedBox(height: AppDimensions.space16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saving ? null : _changePassword,
                      child: _saving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Guardar contraseña'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space32),
            _Section('SESIONES'),
            const _AppLockTile(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.devices_other,
                  color: AppColors.textSecondary),
              title: const Text('Cerrar sesión en todos los dispositivos'),
              subtitle: const Text(
                  'Úsalo si perdiste un teléfono o crees que alguien entró a tu cuenta.'),
              onTap: _logoutEverywhere,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.block, color: AppColors.textSecondary),
              title: const Text('Cuentas bloqueadas'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/profile/settings/blocked'),
            ),
            const SizedBox(height: AppDimensions.space32),
            _Section('ZONA DE PELIGRO'),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.delete_forever,
                  color: AppColors.errorFlare),
              title: Text(
                'Eliminar mi cuenta',
                style: AppTypography.bodyLarge
                    .copyWith(color: AppColors.errorFlare),
              ),
              onTap: _deleteAccount,
            ),
            if (_busy) const LinearProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space12),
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
}


/// Interruptor para pedir huella o rostro al abrir Nexus.
class _AppLockTile extends ConsumerWidget {
  const _AppLockTile();

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool enable) async {
    final auth = ref.read(authControllerProvider.notifier);
    if (enable) {
      if (!await auth.isBiometricAvailable()) {
        if (context.mounted) {
          showMessage(
            context,
            'Este teléfono no tiene huella ni reconocimiento facial configurados.',
            isError: true,
          );
        }
        return;
      }
      if (!await auth.verifyBiometric()) return;
    }
    await ref.read(devicePrefsProvider).setAppLock(enable);
    ref.invalidate(appLockEnabledProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(appLockEnabledProvider).value ?? false;
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      secondary: const Icon(Icons.fingerprint, color: AppColors.textSecondary),
      title: const Text('Bloquear con huella o rostro'),
      subtitle: const Text('Nexus te los pedirá cada vez que lo abras.'),
      value: enabled,
      onChanged: (v) => _toggle(context, ref, v),
    );
  }
}

/// Correo de la cuenta: si está verificado, reenviar el enlace y cambiarlo.
class EmailSection extends ConsumerStatefulWidget {
  const EmailSection({super.key});

  @override
  ConsumerState<EmailSection> createState() => _EmailSectionState();
}

class _EmailSectionState extends ConsumerState<EmailSection> {
  bool _sending = false;

  Future<void> _resend() async {
    setState(() => _sending = true);
    try {
      final message = await ref.read(accountDataSourceProvider).resendVerification();
      if (mounted) showMessage(context, message);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _change() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final changed = await showDialog<bool>(
      context: context,
      builder: (_) => _ChangeEmailDialog(userId: user.id, current: user.email),
    );
    if (changed == true && mounted) {
      await ref.read(authControllerProvider.notifier).refreshUser();
      if (mounted) {
        showMessage(context, 'Correo actualizado. Te enviamos un enlace para verificarlo.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const SizedBox.shrink();
    final verified = user.isVerified;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            verified ? Icons.mark_email_read_outlined : Icons.mark_email_unread_outlined,
            color: verified ? AppColors.karmaVerified : AppColors.warningPulse,
          ),
          title: Text(user.email),
          subtitle: Text(verified ? 'Verificado' : 'Sin verificar: revisa tu bandeja de entrada'),
          trailing: TextButton(onPressed: _change, child: const Text('Cambiar')),
        ),
        if (!verified)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: _sending ? null : _resend,
              icon: _sending
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.send_outlined),
              label: const Text('Reenviar enlace de verificación'),
            ),
          ),
      ],
    );
  }
}

class _ChangeEmailDialog extends ConsumerStatefulWidget {
  const _ChangeEmailDialog({required this.userId, required this.current});

  final String userId;
  final String current;

  @override
  ConsumerState<_ChangeEmailDialog> createState() => _ChangeEmailDialogState();
}

class _ChangeEmailDialogState extends ConsumerState<_ChangeEmailDialog> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(accountDataSourceProvider).updateAccount(widget.userId, {
        'email': _email.text.trim(),
        'currentPassword': _password.text,
      });
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) setState(() => _error = friendlyError(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Cambiar correo'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(labelText: 'Correo nuevo'),
              validator: (v) {
                final value = (v ?? '').trim();
                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)) {
                  return 'Escribe un correo válido';
                }
                if (value.toLowerCase() == widget.current.toLowerCase()) {
                  return 'Es el mismo correo que ya tienes';
                }
                return null;
              },
            ),
            const SizedBox(height: AppDimensions.space12),
            TextFormField(
              controller: _password,
              obscureText: true,
              autofillHints: const [AutofillHints.password],
              decoration: const InputDecoration(labelText: 'Tu contraseña actual'),
              validator: (v) => (v == null || v.isEmpty) ? 'Escribe tu contraseña' : null,
              onFieldSubmitted: (_) => _save(),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppDimensions.space12),
              Text(_error!, style: const TextStyle(color: AppColors.errorFlare)),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: _saving
              ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('Guardar'),
        ),
      ],
    );
  }
}
