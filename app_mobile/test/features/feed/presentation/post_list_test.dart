import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexus_mobile/core/errors/failures.dart';
import 'package:nexus_mobile/features/feed/data/datasources/feed_remote_datasource.dart';
import 'package:nexus_mobile/features/feed/data/models/post_model.dart';
import 'package:nexus_mobile/features/feed/domain/repositories/feed_repository.dart';
import 'package:nexus_mobile/features/feed/presentation/providers/feed_providers.dart';
import 'package:nexus_mobile/features/feed/presentation/screens/post_list_screen.dart';

import '../../../helpers/pump_app.dart';

class _FakeSource extends FeedRemoteDataSource {
  _FakeSource(this.posts) : super(Dio());
  final List<PostModel> posts;
  final paths = <String>[];

  @override
  Future<List<PostModel>> getPostList({required String path, required int offset, required int limit}) async {
    paths.add(path);
    return offset == 0 ? posts : [];
  }
}

class _FakeRepo implements FeedRepository {
  final unbookmarked = <String>[];

  @override
  Future<Either<Failure, Unit>> unbookmarkPost(String postId) async {
    unbookmarked.add(postId);
    return const Right(unit);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PostModel _post(String id) => PostModel.fromJson({
      'id': id,
      'userId': 'u1',
      'content': 'Hola $id',
      'isBookmarked': true,
      'createdAt': '2026-12-19T10:00:00.000Z',
      'updatedAt': '2026-12-19T10:00:00.000Z',
    });

void main() {
  test('saved list asks the bookmarks route and drops a post on unsave', () async {
    final source = _FakeSource([_post('p1'), _post('p2')]);
    final repo = _FakeRepo();
    final container = ProviderContainer(overrides: [
      feedRemoteDataSourceProvider.overrideWithValue(source),
      feedRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final sub = container.listen(postListProvider(PostListSource.saved), (_, _) {});
    addTearDown(sub.close);

    final first = await container.read(postListProvider(PostListSource.saved).future);
    expect(first.map((p) => p.id), ['p1', 'p2']);
    expect(source.paths, ['/posts/bookmarks']);

    await container.read(postListProvider(PostListSource.saved).notifier).toggleBookmark('p1');
    expect(container.read(postListProvider(PostListSource.saved)).value!.map((p) => p.id), ['p2']);
    expect(repo.unbookmarked, ['p1']);
  });

  testWidgets('for you shows an empty state', (tester) async {
    await tester.pumpApp(
      const PostListScreen(source: PostListSource.forYou),
      overrides: [feedRemoteDataSourceProvider.overrideWithValue(_FakeSource(const []))],
    );
    await tester.pumpAndSettle();
    expect(find.text('Para ti'), findsOneWidget);
    expect(find.text('Nada nuevo por ahora'), findsOneWidget);
  });
}
