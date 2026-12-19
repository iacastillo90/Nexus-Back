import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/network/dio_provider.dart';

/// Estado de la voz clonada del usuario.
class VoiceProfileStatus {
  const VoiceProfileStatus({required this.status, this.updatedAt});

  final String status;
  final DateTime? updatedAt;

  bool get isReady => status == 'ready';

  factory VoiceProfileStatus.fromJson(Map<String, dynamic> json) =>
      VoiceProfileStatus(
        status: json['status'] as String? ?? 'unknown',
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? ''),
      );
}

/// Clonado de voz y lectura de texto con esa voz (`/voice`).
class VoiceDataSource {
  VoiceDataSource(this.dio);

  final Dio dio;

  Future<VoiceProfileStatus?> profile() async {
    try {
      final res = await dio.get('/voice/profile');
      final data = res.data;
      return data is Map
          ? VoiceProfileStatus.fromJson(Map<String, dynamic>.from(data))
          : null;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Sube las grabaciones (m4a) y crea o reemplaza la voz del usuario.
  /// Solo se llama después de que la persona autorizó el uso de su voz.
  Future<VoiceProfileStatus> clone(List<String> samplePaths) async {
    try {
      final form = FormData.fromMap({
        'name': 'Mi voz',
        'consent': 'true',
        'samples': [
          for (var i = 0; i < samplePaths.length; i++)
            await MultipartFile.fromFile(
              samplePaths[i],
              filename: 'muestra_${i + 1}.m4a',
              contentType: DioMediaType('audio', 'mp4'),
            ),
        ],
      });
      final res = await dio.post(
        '/voice/clone',
        data: form,
        options: Options(
          sendTimeout: const Duration(minutes: 2),
          receiveTimeout: const Duration(minutes: 2),
        ),
      );
      return VoiceProfileStatus.fromJson(
          Map<String, dynamic>.from(res.data as Map));
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Borra la voz clonada del usuario (aquí y en ElevenLabs).
  Future<void> deleteVoice() async {
    try {
      await dio.delete('/voice/profile');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Devuelve el audio (mp3) del texto leído con la voz del usuario.
  Future<Uint8List> speak(String text) async {
    try {
      final res = await dio.post<List<int>>(
        '/voice/speak',
        data: {'text': text},
        options: Options(
          responseType: ResponseType.bytes,
          receiveTimeout: const Duration(minutes: 1),
        ),
      );
      return Uint8List.fromList(res.data ?? const []);
    } on DioException catch (e) {
      // Con responseType bytes el error también llega en bytes: se lee como JSON.
      final body = e.response?.data;
      if (body is List<int>) {
        try {
          e.response!.data = jsonDecode(utf8.decode(body));
        } catch (_) {}
      }
      throw ApiException.fromDio(e);
    }
  }
}

final voiceDataSourceProvider = Provider<VoiceDataSource>(
  (ref) => VoiceDataSource(ref.watch(networkDioProvider)),
);

final voiceProfileProvider = FutureProvider.autoDispose<VoiceProfileStatus?>(
  (ref) => ref.watch(voiceDataSourceProvider).profile(),
);
