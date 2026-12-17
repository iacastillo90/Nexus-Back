import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'dream_entity.freezed.dart';

/// Estado de un sueño colectivo.
enum DreamStatus { active, completed, archived }

/// 🌙 **Sueño colectivo**
///
/// Historia que escriben varias personas por turnos. La IA va integrando
/// los aportes en [narrative]. Backend: `src/modules/content/dream.service.js`.
@freezed
abstract class DreamEntity with _$DreamEntity {
  const factory DreamEntity({
    required String id,
    required String title,
    required String description,
    required String creatorId,
    required String creatorName,
    String? creatorAvatar,
    required int maxContributions,
    required int currentContributions,
    required DreamStatus status,
    required DateTime createdAt,
    DateTime? completedAt,
    @Default([]) List<String> tags,
    @Default(0) int viewCount,
    @Default(0) int likeCount,
    @Default(false) bool isLiked,

    /// Historia generada por la IA a partir de los aportes.
    String? narrative,
  }) = _DreamEntity;

  const DreamEntity._();

  /// Avance de 0 a 100.
  double getProgress() {
    if (maxContributions == 0) return 0.0;
    return (currentContributions / maxContributions * 100).clamp(0.0, 100.0);
  }

  bool isFull() => currentContributions >= maxContributions;

  /// Si se pueden enviar aportes.
  bool get acceptsContributions => status == DreamStatus.active && !isFull();

  Color getStatusColor() {
    switch (status) {
      case DreamStatus.active:
        return const Color(0xFF00FF85);
      case DreamStatus.completed:
        return const Color(0xFFB026FF);
      case DreamStatus.archived:
        return const Color(0xFF666666);
    }
  }

  String getStatusLabel() {
    switch (status) {
      case DreamStatus.active:
        return 'Activo';
      case DreamStatus.completed:
        return 'Completo';
      case DreamStatus.archived:
        return 'Archivado';
    }
  }

  /// "Quedan 3 turnos" o el estado si ya no está activo.
  String getTimeRemainingText() {
    if (status != DreamStatus.active) return getStatusLabel();
    final remaining = maxContributions - currentContributions;
    return remaining == 1 ? 'Queda 1 turno' : 'Quedan $remaining turnos';
  }

  String getFormattedViewCount() {
    if (viewCount >= 1000000) {
      return '${(viewCount / 1000000).toStringAsFixed(1)} M vistas';
    } else if (viewCount >= 1000) {
      return '${(viewCount / 1000).toStringAsFixed(1)} K vistas';
    }
    return viewCount == 1 ? '1 vista' : '$viewCount vistas';
  }
}
