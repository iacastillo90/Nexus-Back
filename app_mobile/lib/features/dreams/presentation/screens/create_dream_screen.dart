import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../providers/dreams_providers.dart';

/// Crear un sueño colectivo nuevo.
class CreateDreamScreen extends ConsumerStatefulWidget {
  const CreateDreamScreen({super.key});

  @override
  ConsumerState<CreateDreamScreen> createState() => _CreateDreamScreenState();
}

class _CreateDreamScreenState extends ConsumerState<CreateDreamScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _tags = TextEditingController();
  double _turns = 10;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _tags.dispose();
    super.dispose();
  }

  List<String> _parseTags() => _tags.text
      .split(RegExp(r'[,\s]+'))
      .map((t) => t.replaceAll('#', '').trim())
      .where((t) => t.isNotEmpty)
      .map((t) => t.length > 30 ? t.substring(0, 30) : t)
      .toSet()
      .take(5)
      .toList();

  Future<void> _submit() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final dream = await ref.read(dreamCreatorProvider.notifier).create(
          title: _title.text.trim(),
          description: _description.text.trim(),
          maxContributions: _turns.round(),
          tags: _parseTags(),
        );
    if (!mounted) return;
    final state = ref.read(dreamCreatorProvider);
    if (dream == null) {
      showMessage(context, friendlyError(state.error ?? 'No se pudo crear.'),
          isError: true);
      return;
    }
    context.pushReplacement('/dreams/${dream.id}');
  }

  @override
  Widget build(BuildContext context) {
    final busy = ref.watch(dreamCreatorProvider).isLoading;
    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(title: const Text('Nuevo sueño')),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.space16),
          children: [
            Text(
              'Escribe de qué trata. Cada persona suma una parte y la IA va tejiendo la historia.',
              style: AppTypography.bodyMedium
                  .copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppDimensions.space16),
            TextFormField(
              controller: _title,
              maxLength: 120,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (v) => (v ?? '').trim().length < 3
                  ? 'El título necesita al menos 3 caracteres.'
                  : null,
            ),
            const SizedBox(height: AppDimensions.space8),
            TextFormField(
              controller: _description,
              maxLength: 1000,
              minLines: 3,
              maxLines: 8,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Punto de partida',
                hintText: 'Una ciudad donde la lluvia cae hacia arriba…',
              ),
              validator: (v) => (v ?? '').trim().length < 10
                  ? 'Cuéntalo en al menos 10 caracteres.'
                  : null,
            ),
            const SizedBox(height: AppDimensions.space8),
            TextFormField(
              controller: _tags,
              decoration: const InputDecoration(
                labelText: 'Etiquetas (opcional)',
                hintText: 'ciencia ficción, misterio',
              ),
            ),
            const SizedBox(height: AppDimensions.space16),
            Text('Turnos: ${_turns.round()}', style: AppTypography.titleSmall),
            Slider(
              value: _turns,
              min: 2,
              max: 50,
              divisions: 48,
              activeColor: AppColors.cyberPurple,
              label: '${_turns.round()}',
              onChanged: busy ? null : (v) => setState(() => _turns = v),
            ),
            Text(
              'El sueño se completa cuando se llenan los turnos.',
              style: AppTypography.bodySmall
                  .copyWith(color: AppColors.textTertiary),
            ),
            const SizedBox(height: AppDimensions.space24),
            NexusButton(
              text: 'Crear sueño',
              isLoading: busy,
              onPressed: busy ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }
}
