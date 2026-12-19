import 'package:flutter/material.dart';

/// Quién puede ver una publicación. Los valores son los del servidor.
enum PostVisibility {
  public('PUBLIC', 'Todos', 'Cualquier persona en Nexus', Icons.public),
  followers('FOLLOWERS', 'Seguidores', 'Solo quienes te siguen', Icons.group_outlined),
  private('PRIVATE', 'Solo yo', 'Nadie más la ve', Icons.lock_outline);

  const PostVisibility(this.value, this.label, this.description, this.icon);

  final String value;
  final String label;
  final String description;
  final IconData icon;

  static PostVisibility fromValue(String? value) => PostVisibility.values.firstWhere(
        (v) => v.value == value,
        orElse: () => PostVisibility.public,
      );
}
