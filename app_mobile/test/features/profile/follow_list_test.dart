import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/features/profile/presentation/screens/follow_list_screen.dart';

void main() {
  test('FollowUser joins first and last name and tolerates missing ones', () {
    final full = FollowUser.fromJson({'id': 'u1', 'username': 'ana', 'firstName': 'Ana', 'lastName': 'Rojas'});
    expect(full.name, 'Ana Rojas');
    final bare = FollowUser.fromJson({'id': 'u2', 'username': 'beto', 'firstName': null, 'lastName': ' '});
    expect(bare.name, isNull);
    expect(bare.avatarUrl, isNull);
  });

  test('directions map to the API paths', () {
    expect(FollowDirection.followers.path, 'followers');
    expect(FollowDirection.following.path, 'following');
  });
}
