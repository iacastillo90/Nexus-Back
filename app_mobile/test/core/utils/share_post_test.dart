import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/utils/share_post.dart';
import 'package:nexus_mobile/features/feed/domain/entities/post_entity.dart';

void main() {
  test('sin dominio público se comparte solo el texto', () {
    final post = PostEntity(
      id: 'p1',
      userId: 'u1',
      username: 'ana',
      content: 'Hola',
      likesCount: 0,
      commentsCount: 0,
      sharesCount: 0,
      isLiked: false,
      isBookmarked: false,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
    expect(postShareText(post), '@ana en Nexus:\n\nHola');
  });
}
