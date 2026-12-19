import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/features/feed/data/models/post_model.dart';
import 'package:nexus_mobile/features/feed/domain/entities/post_visibility.dart';
import 'package:nexus_mobile/features/moderation/moderation.dart';

void main() {
  group('AdminReport.fromJson', () {
    test('reads a post report with its context', () {
      final r = AdminReport.fromJson({
        'id': 'r1',
        'status': 'pending',
        'reason': 'spam',
        'details': 'Repite enlaces',
        'createdAt': '2026-12-19T10:00:00.000Z',
        'reporter': {'id': 'u1', 'username': 'gil'},
        'user': {'id': 'u2', 'username': 'hugo', 'avatarUrl': null, 'isActive': true},
        'post': {'id': 'p1', 'content': 'Hola', 'mediaUrls': ['https://res.cloudinary.com/x/a.jpg']},
        'pendingReports': 3,
      });
      expect(r.isPost, isTrue);
      expect(r.reporterUsername, 'gil');
      expect(r.username, 'hugo');
      expect(r.postMedia, hasLength(1));
      expect(r.pendingReports, 3);
    });

    test('reads an account report of a suspended user', () {
      final r = AdminReport.fromJson({
        'id': 'r2',
        'reason': 'harassment',
        'createdAt': '2026-12-19T10:00:00.000Z',
        'user': {'id': 'u3', 'username': 'ines', 'isActive': false},
        'post': null,
      });
      expect(r.isPost, isFalse);
      expect(r.userActive, isFalse);
      expect(r.details, isNull);
      expect(r.pendingReports, 1);
    });
  });

  group('Visibilidad', () {
    test('maps server values and falls back to public', () {
      expect(PostVisibility.fromValue('FOLLOWERS'), PostVisibility.followers);
      expect(PostVisibility.fromValue('PRIVATE'), PostVisibility.private);
      expect(PostVisibility.fromValue(null), PostVisibility.public);
      expect(PostVisibility.fromValue('OTRA'), PostVisibility.public);
    });

    test('post model keeps the visibility from the server', () {
      final post = PostModel.fromJson({
        'id': 'p1',
        'userId': 'u1',
        'content': 'Solo seguidores',
        'visibility': 'FOLLOWERS',
        'createdAt': '2026-12-19T10:00:00.000Z',
        'updatedAt': '2026-12-19T10:00:00.000Z',
      }).toEntity();
      expect(post.visibility, 'FOLLOWERS');
    });
  });
}
