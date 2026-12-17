import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/features/feed/domain/entities/post_entity.dart';
import 'package:nexus_mobile/features/feed/presentation/widgets/post_card.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  final post = PostEntity(
    id: 'p1',
    userId: 'u1',
    username: 'ana',
    content: 'Mi primer post',
    likesCount: 10,
    commentsCount: 5,
    sharesCount: 0,
    isLiked: false,
    isBookmarked: false,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  testWidgets('muestra autor, texto y contadores', (tester) async {
    await tester.pumpApp(PostCard(post: post));

    expect(find.textContaining('ana'), findsWidgets);
    expect(find.text('Mi primer post'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('llama a onTap al tocar la tarjeta', (tester) async {
    var tapped = false;
    await tester.pumpApp(PostCard(post: post, onTap: () => tapped = true));
    await tester.tap(find.text('Mi primer post'));
    expect(tapped, isTrue);
  });
}
