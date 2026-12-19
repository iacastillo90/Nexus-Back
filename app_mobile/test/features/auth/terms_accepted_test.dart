import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/features/auth/data/models/user_model.dart';

void main() {
  Map<String, dynamic> base() => {
        'id': 'u1',
        'username': 'ana',
        'email': 'ana@example.com',
        'createdAt': '2026-12-19T10:00:00.000Z',
        'updatedAt': '2026-12-19T10:00:00.000Z',
      };

  test('reads that the terms must be accepted again', () {
    final user = UserModel.fromJson({
      ...base(),
      'termsAccepted': false,
      'termsVersionCurrent': '2026-12-19',
    }).toEntity();
    expect(user.termsAccepted, isFalse);
    expect(user.termsVersionCurrent, '2026-12-19');
  });

  test('does not block a session when the server does not say', () {
    final user = UserModel.fromJson(base()).toEntity();
    expect(user.termsAccepted, isTrue);
  });
}
