/// Mentor de IA que responde desde el servidor.
class Mentor {
  const Mentor({
    required this.id,
    required this.name,
    required this.role,
    required this.description,
    required this.emoji,
  });

  final String id;
  final String name;
  final String role;
  final String description;
  final String emoji;

  factory Mentor.fromJson(Map<String, dynamic> json) => Mentor(
        id: json['id'] as String,
        name: json['name'] as String? ?? '',
        role: json['role'] as String? ?? '',
        description: json['description'] as String? ?? '',
        emoji: json['emoji'] as String? ?? '🤖',
      );
}

/// Un turno de la conversación con un mentor.
class MentorTurn {
  const MentorTurn({required this.fromMentor, required this.content, required this.at, this.failed = false});

  final bool fromMentor;
  final String content;
  final DateTime at;
  final bool failed;

  Map<String, dynamic> toJson() => {'role': fromMentor ? 'mentor' : 'user', 'content': content};
}
