import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nexus_mobile/core/storage/cache_service.dart';
import 'package:nexus_mobile/features/feed/data/datasources/feed_remote_datasource.dart';
import 'package:nexus_mobile/features/feed/data/models/post_model.dart';
import 'package:nexus_mobile/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockFeedRemoteDataSource extends Mock implements FeedRemoteDataSource {}

PostModel post(String id) => PostModel.fromJson({
      'id': id,
      'userId': 'u1',
      'username': 'ana',
      'content': 'Hola $id',
      'mediaUrls': <String>[],
      'likesCount': 3,
      'commentsCount': 1,
      'sharesCount': 0,
      'isLiked': false,
      'isBookmarked': false,
      'createdAt': '2026-12-01T10:00:00.000Z',
      'updatedAt': '2026-12-01T10:00:00.000Z',
    });

void main() {
  late MockFeedRemoteDataSource remote;
  late FeedRepositoryImpl repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    remote = MockFeedRemoteDataSource();
    repository = FeedRepositoryImpl(remoteDataSource: remote, cache: await CacheService.open());
  });

  group('getFeed', () {
    test('devuelve los posts de la red', () async {
      when(() => remote.getFeed(offset: 0, limit: 10)).thenAnswer((_) async => [post('1'), post('2')]);

      final result = await repository.getFeed(offset: 0, limit: 10);

      expect(result.getOrElse(() => []).map((p) => p.id), ['1', '2']);
    });

    test('sin conexión muestra la última portada guardada', () async {
      when(() => remote.getFeed(offset: 0, limit: 10)).thenAnswer((_) async => [post('1')]);
      await repository.getFeed(offset: 0, limit: 10);

      when(() => remote.getFeed(offset: 0, limit: 10)).thenThrow(Exception('sin red'));
      final result = await repository.getFeed(offset: 0, limit: 10);

      expect(result.getOrElse(() => []).single.content, 'Hola 1');
    });

    test('sin conexión y sin caché devuelve el error', () async {
      when(() => remote.getFeed(offset: 0, limit: 10)).thenThrow(Exception('sin red'));
      final result = await repository.getFeed(offset: 0, limit: 10);
      expect(result.isLeft(), isTrue);
    });

    test('las páginas siguientes no usan el caché', () async {
      when(() => remote.getFeed(offset: 0, limit: 10)).thenAnswer((_) async => [post('1')]);
      await repository.getFeed(offset: 0, limit: 10);

      when(() => remote.getFeed(offset: 10, limit: 10)).thenThrow(Exception('sin red'));
      final result = await repository.getFeed(offset: 10, limit: 10);
      expect(result.isLeft(), isTrue);
    });
  });

  test('un like fallido devuelve error para deshacer el cambio en pantalla', () async {
    when(() => remote.likePost('1')).thenThrow(Exception('sin red'));
    final result = await repository.likePost('1');
    expect(result.isLeft(), isTrue);
  });
}
