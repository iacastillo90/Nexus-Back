import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../core/widgets/state_views.dart';
import '../providers/challenges_providers.dart';

/// Formulario para que administración publique un desafío.
class CreateChallengeScreen extends ConsumerStatefulWidget {
  const CreateChallengeScreen({super.key});

  @override
  ConsumerState<CreateChallengeScreen> createState() => _CreateChallengeScreenState();
}

class _CreateChallengeScreenState extends ConsumerState<CreateChallengeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _count = TextEditingController(text: '3');
  final _points = TextEditingController(text: '50');
  final _badge = TextEditingController();
  String _type = 'weekly';
  String? _tone = 'positive';
  late DateTime _start = DateUtils.dateOnly(DateTime.now());
  late DateTime _end = _start.add(const Duration(days: 7));
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _count.dispose();
    _points.dispose();
    _badge.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool start}) async {
    final now = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: start ? _start : _end,
      firstDate: start ? now : _start.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() {
      if (start) {
        _start = picked;
        if (!_end.isAfter(_start)) _end = _start.add(const Duration(days: 1));
      } else {
        _end = picked;
      }
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref.read(challengesDataSourceProvider).create(
            title: _title.text.trim(),
            description: _description.text.trim(),
            type: _type,
            tone: _tone,
            count: int.parse(_count.text),
            points: int.parse(_points.text),
            badge: _badge.text.trim(),
            startDate: _start,
            // Hasta el final del último día.
            endDate: _end.add(const Duration(hours: 23, minutes: 59)),
          );
      ref.invalidate(challengesProvider(mine: false));
      if (!mounted) return;
      showMessage(context, 'Desafío publicado.');
      context.pop();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String? _number(String? v, {required int min, required int max}) {
    final n = int.tryParse(v ?? '');
    if (n == null || n < min || n > max) return 'Entre $min y $max';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final loc = MaterialLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(title: const Text('Nuevo desafío')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppDimensions.space16),
          children: [
            TextFormField(
              controller: _title,
              maxLength: 120,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (v) => (v ?? '').trim().length < 3 ? 'Usa al menos 3 caracteres' : null,
            ),
            TextFormField(
              controller: _description,
              maxLength: 1000,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Descripción (opcional)'),
            ),
            const SizedBox(height: AppDimensions.space12),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Tipo'),
              items: const [
                DropdownMenuItem(value: 'daily', child: Text('Diario')),
                DropdownMenuItem(value: 'weekly', child: Text('Semanal')),
                DropdownMenuItem(value: 'special', child: Text('Especial')),
              ],
              onChanged: (v) => setState(() => _type = v ?? _type),
            ),
            const SizedBox(height: AppDimensions.space12),
            DropdownButtonFormField<String?>(
              initialValue: _tone,
              decoration: const InputDecoration(
                labelText: 'Cuenta publicaciones con tono',
                helperText: 'El tono lo detecta Nexus al publicar.',
              ),
              items: const [
                DropdownMenuItem(value: 'positive', child: Text('Positivo')),
                DropdownMenuItem(value: 'neutral', child: Text('Neutral')),
                DropdownMenuItem(value: 'negative', child: Text('Negativo')),
                DropdownMenuItem(value: null, child: Text('Cualquiera')),
              ],
              onChanged: (v) => setState(() => _tone = v),
            ),
            const SizedBox(height: AppDimensions.space12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _count,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Publicaciones'),
                    validator: (v) => _number(v, min: 1, max: 1000),
                  ),
                ),
                const SizedBox(width: AppDimensions.space12),
                Expanded(
                  child: TextFormField(
                    controller: _points,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Karma de premio'),
                    validator: (v) => _number(v, min: 0, max: 10000),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space12),
            TextFormField(
              controller: _badge,
              maxLength: 60,
              decoration: const InputDecoration(labelText: 'Insignia (opcional)'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: const Text('Empieza'),
              trailing: Text(loc.formatMediumDate(_start)),
              onTap: () => _pickDate(start: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event_available),
              title: const Text('Termina'),
              trailing: Text(loc.formatMediumDate(_end)),
              onTap: () => _pickDate(start: false),
            ),
            const SizedBox(height: AppDimensions.space24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Publicar desafío'),
            ),
          ],
        ),
      ),
    );
  }
}
