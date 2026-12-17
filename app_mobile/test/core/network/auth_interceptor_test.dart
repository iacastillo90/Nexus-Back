import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nexus_mobile/core/network/interceptors/auth_interceptor.dart';
import 'package:nexus_mobile/core/network/interceptors/envelope_interceptor.dart';
import 'package:nexus_mobile/core/storage/storage_service.dart';

class MockStorage extends Mock implements StorageService {}

/// Servidor falso: responde según la ruta y el token recibido.
class FakeServer implements HttpClientAdapter {
  String validToken = 'nuevo';
  int refreshCalls = 0;
  int refreshStatus = 200;
  final List<String?> seenTokens = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? body, Future<void>? cancel) async {
    if (options.path == '/auth/refresh') {
      refreshCalls++;
      if (refreshStatus != 200) return _json(refreshStatus, {'error': 'Unauthorized', 'message': 'Sesión vencida'});
      return _json(200, {'token': validToken, 'refreshToken': 'rt2', 'user': {}});
    }
    final auth = options.headers['Authorization'] as String?;
    seenTokens.add(auth);
    if (auth != 'Bearer $validToken') return _json(401, {'error': 'Unauthorized', 'message': 'Token vencido'});
    return _json(200, {'success': true, 'data': {'ok': true}, 'meta': {'total': 1}});
  }

  ResponseBody _json(int status, Object body) => ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {Headers.contentTypeHeader: [Headers.jsonContentType]},
      );

  @override
  void close({bool force = false}) {}
}

void main() {
  late MockStorage storage;
  late FakeServer server;
  late Dio dio;
  late int expired;
  String? token;

  setUp(() {
    storage = MockStorage();
    server = FakeServer();
    expired = 0;
    token = 'viejo';
    when(() => storage.getToken()).thenAnswer((_) async => token);
    when(() => storage.getRefreshToken()).thenAnswer((_) async => 'rt1');
    when(() => storage.saveSession(token: any(named: 'token'), refreshToken: any(named: 'refreshToken')))
        .thenAnswer((inv) async => token = inv.namedArguments[#token] as String);
    when(() => storage.clearSession()).thenAnswer((_) async => token = null);

    final refreshClient = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = server
      ..interceptors.add(EnvelopeInterceptor());
    dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = server
      ..interceptors.addAll([
        AuthInterceptor(storage: storage, refreshClient: refreshClient, onSessionExpired: () => expired++),
        EnvelopeInterceptor(),
      ]);
  });

  test('quita el sobre { success, data } y guarda meta', () async {
    token = 'nuevo';
    final res = await dio.get('/posts');
    expect(res.data, {'ok': true});
    expect(res.extra['meta'], {'total': 1});
  });

  test('con token vencido lo renueva y repite la petición', () async {
    final res = await dio.get('/posts');

    expect(res.data, {'ok': true});
    expect(server.refreshCalls, 1);
    verify(() => storage.saveSession(token: 'nuevo', refreshToken: 'rt2')).called(1);
    expect(server.seenTokens, ['Bearer viejo', 'Bearer nuevo']);
  });

  test('varias peticiones vencidas a la vez renuevan una sola vez', () async {
    final results = await Future.wait([dio.get('/a'), dio.get('/b'), dio.get('/c')]);
    expect(results.map((r) => r.data), everyElement({'ok': true}));
    expect(server.refreshCalls, 1);
  });

  test('si la renovación es rechazada borra la sesión y avisa', () async {
    server.refreshStatus = 401;
    await expectLater(dio.get('/posts'), throwsA(isA<DioException>()));
    verify(() => storage.clearSession()).called(1);
    expect(expired, 1);
  });

  test('no manda el token a /auth/login', () async {
    final seen = <String?>[];
    dio.httpClientAdapter = _Capture(seen);
    await dio.post('/auth/login', data: {'email': 'a@b.c', 'password': 'x'});
    expect(seen.single, isNull);
  });
}

class _Capture implements HttpClientAdapter {
  _Capture(this.seen);
  final List<String?> seen;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? body, Future<void>? cancel) async {
    seen.add(options.headers['Authorization'] as String?);
    return ResponseBody.fromString('{}', 200, headers: {Headers.contentTypeHeader: [Headers.jsonContentType]});
  }

  @override
  void close({bool force = false}) {}
}
