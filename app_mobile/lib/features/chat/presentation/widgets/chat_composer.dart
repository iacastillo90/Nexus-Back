import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

/// Caja para escribir y enviar un mensaje.
class ChatComposer extends StatefulWidget {
  const ChatComposer({
    super.key,
    required this.onSend,
    this.onTyping,
    this.enabled = true,
    this.hint = 'Escribe un mensaje',
    this.maxLength = 4000,
  });

  /// Devuelve false si no se pudo enviar: el texto vuelve al campo.
  final Future<bool?> Function(String text) onSend;
  final int maxLength;
  final VoidCallback? onTyping;
  final bool enabled;
  final String hint;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final _controller = TextEditingController();
  bool _hasText = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || !widget.enabled) return;
    _controller.clear();
    setState(() => _hasText = false);
    final ok = await widget.onSend(text);
    if (ok == false && mounted && _controller.text.isEmpty) {
      _controller.text = text;
      setState(() => _hasText = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        decoration: const BoxDecoration(
          color: AppColors.voidBlack,
          border: Border(top: BorderSide(color: AppColors.glassLight)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                enabled: widget.enabled,
                minLines: 1,
                maxLines: 5,
                maxLength: widget.maxLength,
                textCapitalization: TextCapitalization.sentences,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  counterText: '',
                  filled: true,
                  fillColor: AppColors.deepSpace,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: AppColors.glassLight),
                  ),
                ),
                onChanged: (value) {
                  final has = value.trim().isNotEmpty;
                  if (has != _hasText) setState(() => _hasText = has);
                  if (has) widget.onTyping?.call();
                },
                onSubmitted: (_) => _send(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: 'Enviar',
              onPressed: _hasText && widget.enabled ? _send : null,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.nexusBlue,
                foregroundColor: AppColors.voidBlack,
                disabledBackgroundColor: AppColors.carbonFiber,
              ),
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}
