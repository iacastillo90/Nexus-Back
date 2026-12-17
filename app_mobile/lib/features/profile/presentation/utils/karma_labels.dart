import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

/// Nombre del nivel de karma en español (la API lo manda en inglés).
String karmaTierLabel(String tier) {
  final t = tier.toLowerCase();
  if (t.contains('verified')) return 'Humano verificado';
  if (t.contains('established')) return 'Establecido';
  if (t.contains('newcomer')) return 'Recién llegado';
  if (t.contains('suspicious')) return 'En revisión';
  return tier;
}

Color karmaTierColor(String tier) {
  final t = tier.toLowerCase();
  if (t.contains('verified')) return AppColors.karmaVerified;
  if (t.contains('established')) return AppColors.karmaEstablished;
  if (t.contains('newcomer')) return AppColors.karmaNewcomer;
  if (t.contains('suspicious')) return AppColors.karmaSuspicious;
  return AppColors.textSecondary;
}

/// Puntaje 0–1000 a 0–1 para el anillo del avatar.
double karmaRatio(int score) => (score / 1000).clamp(0.0, 1.0);
