/// Fechas y horas en español, siempre en la hora local del teléfono.
library;

String _two(int n) => n.toString().padLeft(2, '0');

/// "ahora", "hace 5 min", "hace 2 h", "hace 3 d" o la fecha.
String timeAgo(DateTime when, {DateTime? now}) {
  final local = when.toLocal();
  final diff = (now ?? DateTime.now()).difference(local);
  if (diff.inSeconds < 60) return 'ahora';
  if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
  if (diff.inHours < 24) return 'hace ${diff.inHours} h';
  if (diff.inDays < 7) return 'hace ${diff.inDays} d';
  return shortDate(local);
}

/// "14:05"
String clockTime(DateTime when) {
  final local = when.toLocal();
  return '${_two(local.hour)}:${_two(local.minute)}';
}

/// "17/12/2026"
String shortDate(DateTime when) {
  final local = when.toLocal();
  return '${_two(local.day)}/${_two(local.month)}/${local.year}';
}
