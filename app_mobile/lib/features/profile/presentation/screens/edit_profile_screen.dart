import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/nexus_network_image.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../settings/data/account_datasource.dart';
import '../../domain/entities/profile_entity.dart';
import '../providers/profile_providers.dart';

/// Editar nombre, usuario, bio, ubicación, sitio web, foto y portada.
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bio = TextEditingController();
  final _location = TextEditingController();
  final _website = TextEditingController();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _username = TextEditingController();
  Map<String, String> _account = const {};
  final _picker = ImagePicker();
  bool _filled = false;
  bool _saving = false;
  bool _uploadingAvatar = false;
  bool _uploadingCover = false;

  @override
  void initState() {
    super.initState();
    _loadAccount();
  }

  /// Nombre y usuario se leen de la cuenta, no del perfil público.
  Future<void> _loadAccount() async {
    final me = ref.read(currentUserProvider);
    if (me == null) return;
    _username.text = me.username;
    _firstName.text = me.firstName ?? '';
    _lastName.text = me.lastName ?? '';
    _account = {'username': me.username, 'firstName': me.firstName ?? '', 'lastName': me.lastName ?? ''};
    try {
      final data = await ref.read(accountDataSourceProvider).fetchAccount(me.id);
      if (!mounted) return;
      final fresh = {
        'username': (data['username'] as String?) ?? me.username,
        'firstName': (data['firstName'] as String?) ?? '',
        'lastName': (data['lastName'] as String?) ?? '',
      };
      // Solo se pisa lo que la persona todavía no tocó.
      if (_username.text == _account['username']) _username.text = fresh['username']!;
      if (_firstName.text == _account['firstName']) _firstName.text = fresh['firstName']!;
      if (_lastName.text == _account['lastName']) _lastName.text = fresh['lastName']!;
      _account = fresh;
    } catch (_) {
      // Se queda con los datos de la sesión.
    }
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _username.dispose();
    _bio.dispose();
    _location.dispose();
    _website.dispose();
    super.dispose();
  }

  void _fill(ProfileEntity profile) {
    if (_filled) return;
    _filled = true;
    _bio.text = profile.bio ?? '';
    _location.text = profile.location ?? '';
    _website.text = profile.website ?? '';
  }

  Future<void> _pickImage({required bool cover}) async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: cover ? 1600 : 800,
      maxHeight: cover ? 900 : 800,
      imageQuality: 85,
    );
    if (image == null) return;
    setState(() => cover ? _uploadingCover = true : _uploadingAvatar = true);
    final error = await ref.read(currentProfileProvider.notifier).uploadImage(image.path, cover: cover);
    if (!mounted) return;
    setState(() => cover ? _uploadingCover = false : _uploadingAvatar = false);
    showMessage(
      context,
      error ?? (cover ? 'Portada actualizada.' : 'Foto de perfil actualizada.'),
      isError: error != null,
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final me = ref.read(currentUserProvider);
    final changes = <String, Object?>{
      if (_username.text.trim() != _account['username']) 'username': _username.text.trim(),
      if (_firstName.text.trim() != _account['firstName'])
        'firstName': _firstName.text.trim().isEmpty ? null : _firstName.text.trim(),
      if (_lastName.text.trim() != _account['lastName'])
        'lastName': _lastName.text.trim().isEmpty ? null : _lastName.text.trim(),
    };
    if (me != null && changes.isNotEmpty) {
      try {
        await ref.read(accountDataSourceProvider).updateAccount(me.id, changes);
        await ref.read(authControllerProvider.notifier).refreshUser();
      } catch (e) {
        if (!mounted) return;
        setState(() => _saving = false);
        showError(context, e);
        return;
      }
    }
    final error = await ref.read(currentProfileProvider.notifier).updateProfile(
          bio: _bio.text.trim(),
          location: _location.text.trim(),
          website: _website.text.trim(),
        );
    if (!mounted) return;
    setState(() => _saving = false);
    if (error != null) {
      showMessage(context, error, isError: true);
      return;
    }
    showMessage(context, 'Perfil guardado.');
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(currentProfileProvider);

    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: const Text('Editar perfil'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(
                    'Guardar',
                    style: AppTypography.labelLarge.copyWith(
                      color: AppColors.nexusBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ],
      ),
      body: profileState.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.read(currentProfileProvider.notifier).refresh(),
        ),
        data: (profile) {
          _fill(profile);
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppDimensions.space16),
              children: [
                _CoverPicker(
                  url: profile.coverImage,
                  busy: _uploadingCover,
                  onTap: () => _pickImage(cover: true),
                ),
                const SizedBox(height: AppDimensions.space16),
                Center(
                  child: _AvatarPicker(
                    url: profile.avatar,
                    initials: profile.initials,
                    busy: _uploadingAvatar,
                    onTap: () => _pickImage(cover: false),
                  ),
                ),
                const SizedBox(height: AppDimensions.space24),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _firstName,
                        maxLength: 50,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(labelText: 'Nombre'),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space12),
                    Expanded(
                      child: TextFormField(
                        controller: _lastName,
                        maxLength: 50,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(labelText: 'Apellido'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.space12),
                TextFormField(
                  controller: _username,
                  maxLength: 30,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    labelText: 'Nombre de usuario',
                    prefixText: '@',
                  ),
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.length < 3) return 'Usa al menos 3 caracteres';
                    if (!RegExp(r'^[a-zA-Z0-9_.]+$').hasMatch(v)) {
                      return 'Solo letras, números, punto y guion bajo';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.space12),
                TextFormField(
                  controller: _bio,
                  maxLines: 4,
                  maxLength: 500,
                  decoration: const InputDecoration(labelText: 'Biografía', hintText: 'Cuéntanos sobre ti'),
                ),
                const SizedBox(height: AppDimensions.space12),
                TextFormField(
                  controller: _location,
                  maxLength: 100,
                  decoration: const InputDecoration(
                    labelText: 'Ubicación',
                    hintText: 'Ciudad, país',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: AppDimensions.space12),
                TextFormField(
                  controller: _website,
                  keyboardType: TextInputType.url,
                  maxLength: 255,
                  decoration: const InputDecoration(
                    labelText: 'Sitio web',
                    hintText: 'https://tusitio.com',
                    prefixIcon: Icon(Icons.link),
                  ),
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) return null;
                    final uri = Uri.tryParse(v);
                    if (uri == null || !(uri.scheme == 'https' || uri.scheme == 'http') || uri.host.isEmpty) {
                      return 'Escribe una dirección completa, con https://';
                    }
                    return null;
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AvatarPicker extends StatelessWidget {
  const _AvatarPicker({required this.url, required this.initials, required this.busy, required this.onTap});

  final String? url;
  final String initials;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Cambiar foto de perfil',
      child: GestureDetector(
        onTap: busy ? null : onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.darkMatter,
              child: url == null
                  ? Text(initials, style: AppTypography.headlineMedium.copyWith(color: AppColors.textPrimary))
                  : ClipOval(child: NexusNetworkImage(imageUrl: url!, width: 100, height: 100)),
            ),
            if (busy) const CircularProgressIndicator(color: AppColors.nexusBlue),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(color: AppColors.nexusBlue, shape: BoxShape.circle),
                child: const Icon(Icons.camera_alt, size: 18, color: AppColors.voidBlack),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoverPicker extends StatelessWidget {
  const _CoverPicker({required this.url, required this.busy, required this.onTap});

  final String? url;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Cambiar portada',
      child: InkWell(
        onTap: busy ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 120,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (url != null)
                  NexusNetworkImage(imageUrl: url!, height: 120)
                else
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [AppColors.nexusBlue, AppColors.cyberPurple]),
                    ),
                  ),
                Container(color: AppColors.scrimLight),
                Center(
                  child: busy
                      ? const CircularProgressIndicator(color: AppColors.textPrimary)
                      : const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.image_outlined, color: AppColors.textPrimary),
                            SizedBox(width: 8),
                            Text('Cambiar portada', style: TextStyle(color: AppColors.textPrimary)),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
