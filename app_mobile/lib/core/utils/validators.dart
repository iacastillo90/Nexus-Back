/// Validaciones de formularios. Siguen las mismas reglas que el servidor.
class Validators {
  Validators._();

  static final _emailRegex =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  static final _usernameRegex = RegExp(r'^[a-zA-Z0-9_.]+$');

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Escribe tu correo';
    if (v.length > 255 || !_emailRegex.hasMatch(v)) {
      return 'Escribe un correo válido';
    }
    return null;
  }

  /// Contraseña nueva: entre 8 y 128 caracteres.
  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Escribe una contraseña';
    if (value.length < 8) return 'Usa al menos 8 caracteres';
    if (value.length > 128) return 'Usa 128 caracteres como máximo';
    return null;
  }

  /// Nombre de usuario: 3 a 30 caracteres, letras, números, punto y guion bajo.
  static String? username(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Elige un nombre de usuario';
    if (v.length < 3) return 'Usa al menos 3 caracteres';
    if (v.length > 30) return 'Usa 30 caracteres como máximo';
    if (!_usernameRegex.hasMatch(v)) {
      return 'Solo letras, números, punto y guion bajo';
    }
    return null;
  }

  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return fieldName == null ? 'Este campo es obligatorio' : 'Escribe $fieldName';
    }
    return null;
  }
}
