import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../config/app_config.dart';
import '../storage/storage_service.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/envelope_interceptor.dart';

/// Cuenta las veces que la sesión caducó sin poder renovarse.
/// El controlador de sesión lo escucha para volver a la pantalla de login.
final sessionExpiredProvider = StateProvider<int>((ref) => 0);

BaseOptions _baseOptions() => BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      headers: {'Accept': 'application/json'},
    );

/// Cliente HTTP de la app: añade el token, lo renueva y quita el sobre `{ data }`.
final networkDioProvider = Provider<Dio>((ref) {
  final storage = ref.watch(storageServiceProvider);

  // Cliente aparte para renovar el token y repetir la petición.
  final refreshClient = Dio(_baseOptions())..interceptors.add(EnvelopeInterceptor());

  final dio = Dio(_baseOptions());
  dio.interceptors.addAll([
    AuthInterceptor(
      storage: storage,
      refreshClient: refreshClient,
      onSessionExpired: () => ref.read(sessionExpiredProvider.notifier).state++,
    ),
    EnvelopeInterceptor(),
    // Solo en desarrollo, y sin cabeceras ni cuerpos: llevan tokens y contraseñas.
    if (kDebugMode)
      PrettyDioLogger(
        requestHeader: false,
        requestBody: false,
        responseBody: false,
        error: true,
        compact: true,
      ),
  ]);
  return dio;
});
