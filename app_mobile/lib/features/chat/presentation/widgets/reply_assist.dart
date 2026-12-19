import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../ai/data/ai_datasource.dart';

/// Ayudas para responder el último mensaje recibido. Nada se envía solo:
/// lo elegido queda en la caja para que la persona lo revise.
class ReplyAssist extends ConsumerStatefulWidget {
  const ReplyAssist({
    required this.senderId,
    required this.message,
    required this.onPick,
    super.key,
  });

  final String senderId;

  /// El último mensaje de la otra persona.
  final String message;
  final ValueChanged<String> onPick;

  @override
  ConsumerState<ReplyAssist> createState() => _ReplyAssistState();
}

class _ReplyAssistState extends ConsumerState<ReplyAssist> {
  List<String>? _replies;
  bool _loadingReplies = false;
  bool _loadingEcho = false;
  String? _forMessage;

  @override
  void didUpdateWidget(ReplyAssist old) {
    super.didUpdateWidget(old);
    if (old.message != widget.message) _replies = null;
  }

  Future<void> _suggest() async {
    setState(() => _loadingReplies = true);
    try {
      final replies = await ref.read(aiDataSourceProvider).smartReplies(widget.message);
      if (!mounted) return;
      setState(() {
        _replies = replies;
        _forMessage = widget.message;
      });
      if (replies.isEmpty) showMessage(context, 'No se nos ocurrió nada esta vez.');
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _loadingReplies = false);
    }
  }

  Future<void> _echo() async {
    setState(() => _loadingEcho = true);
    try {
      final reply = await ref.read(aiDataSourceProvider).autoReply(
            senderId: widget.senderId,
            message: widget.message,
          );
      if (mounted && reply.isNotEmpty) widget.onPick(reply);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _loadingEcho = false);
    }
  }

  Widget _spinner() => const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2));

  @override
  Widget build(BuildContext context) {
    final replies = _forMessage == widget.message ? _replies : null;
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        children: [
          if (replies == null)
            ActionChip(
              avatar: _loadingReplies ? _spinner() : const Icon(Icons.auto_awesome, size: 16),
              label: const Text('Sugerir respuestas'),
              onPressed: _loadingReplies ? null : _suggest,
            )
          else
            for (final r in replies)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ActionChip(label: Text(r), onPressed: () => widget.onPick(r)),
              ),
          const SizedBox(width: 8),
          ActionChip(
            avatar: _loadingEcho
                ? _spinner()
                : const Icon(Icons.record_voice_over_outlined, size: 16, color: AppColors.nexusBlue),
            label: const Text('Echo: con tu estilo'),
            tooltip: 'Echo escribe una respuesta como tú. Revísala antes de enviarla.',
            onPressed: _loadingEcho ? null : _echo,
          ),
        ],
      ),
    );
  }
}
