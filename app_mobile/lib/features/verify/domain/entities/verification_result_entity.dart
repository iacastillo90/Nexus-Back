import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'verification_result_entity.freezed.dart';

/// 🛡️ **Estados de Verificación**
enum VerificationStatus {
  verified,
  suspicious,
  fake,
  unknown,
}

/// 🛡️ **Entidad de Resultado de Verificación**
///
/// Representa el análisis de autenticidad de un contenido (Post/Imagen).
/// Utiliza Content DNA y firmas criptográficas para detectar manipulaciones.
///
/// **Responsabilidades:**
/// - Informar si el contenido es original o manipulado (Deepfake).
/// - Mostrar el puntaje de confianza (Authenticity Score).
/// - Listar modificaciones detectadas.
///
/// **Referencias:**
/// - Backend: `src/services/verification.service.js`
@freezed
abstract class VerificationResultEntity with _$VerificationResultEntity {
  const factory VerificationResultEntity({
    /// ID del contenido analizado.
    required String contentId,

    /// Hash único del contenido (Content DNA).
    required String contentDNA,

    /// Estado final del análisis.
    required VerificationStatus status,

    /// Puntuación de autenticidad (0-100).
    /// 100 = Totalmente original.
    required double authenticityScore,

    /// Fecha de verificación.
    required DateTime verifiedAt,

    /// Autor original detectado (si es un repost).
    String? originalAuthor,

    /// Fuente original (URL/Plataforma).
    String? originalSource,

    /// Fecha de publicación original.
    DateTime? originalDate,

    /// Lista de alteraciones detectadas (ej: "Face swap", "Audio noise").
    @Default([]) List<String> modifications,
  }) = _VerificationResultEntity;

  const VerificationResultEntity._();

  /// 🎨 **Color del Estado**
  Color getStatusColor() {
    switch (status) {
      case VerificationStatus.verified:
        return const Color(0xFF00FF85); // Green
      case VerificationStatus.suspicious:
        return const Color(0xFFFF9500); // Orange
      case VerificationStatus.fake:
        return const Color(0xFFFF4444); // Red
      case VerificationStatus.unknown:
        return const Color(0xFF666666); // Gray
    }
  }

  /// 🏷️ **Etiqueta del Estado**
  String getStatusLabel() {
    switch (status) {
      case VerificationStatus.verified:
        return 'Verificado';
      case VerificationStatus.suspicious:
        return 'Sospechoso';
      case VerificationStatus.fake:
        return 'Falso';
      case VerificationStatus.unknown:
        return 'No encontrado';
    }
  }

  /// 🛡️ **Icono del Estado**
  IconData getStatusIcon() {
    switch (status) {
      case VerificationStatus.verified:
        return Icons.verified;
      case VerificationStatus.suspicious:
        return Icons.warning;
      case VerificationStatus.fake:
        return Icons.dangerous;
      case VerificationStatus.unknown:
        return Icons.help_outline;
    }
  }

  /// 📝 **Descripción de Autenticidad**
  String getAuthenticityDescription() {
    if (status == VerificationStatus.unknown) {
      return 'Este contenido no está registrado en Nexus';
    }
    if (percent >= 90) {
      return 'Contenido auténtico';
    } else if (percent >= 70) {
      return 'Probablemente auténtico';
    } else if (percent >= 50) {
      return 'Autenticidad incierta';
    } else if (percent >= 30) {
      return 'Probablemente modificado';
    } else {
      return 'Muy sospechoso';
    }
  }

  /// 🧬 **Preview del DNA**
  ///
  /// Muestra los primeros 16 caracteres del hash para visualización técnica.
  /// El servidor manda la puntuación de 0 a 1; versiones viejas, de 0 a 100.
  int get percent =>
      (authenticityScore <= 1 ? authenticityScore * 100 : authenticityScore)
          .round()
          .clamp(0, 100);

  String getDNAPreview() {
    if (contentDNA.length <= 16) return contentDNA;
    return '${contentDNA.substring(0, 16)}...';
  }
}
