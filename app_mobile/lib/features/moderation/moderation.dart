import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../core/network/api_error.dart';
import '../../core/network/dio_provider.dart';
import '../../core/widgets/state_views.dart';
import '../feed/presentation/providers/feed_providers.dart';

/// Motivos que acepta el servidor, con su texto para la persona.
const reportReasons = <String, String>{
  'spam': 'Spam o publicidad',
  'harassment': 'Acoso o intimidación',
  'hate': 'Discurso de odio',
  'violence': 'Violencia o amenazas',
  'sexual': 'Contenido sexual',
  'self_harm': 'Autolesión o suicidio',
  'misinformation': 'Información falsa',
  'other': 'Otro motivo',
};

class BlockedUser {
  const BlockedUser({required this.id, required this.username, this.avatarUrl});
  final String id;
  final String username;
  final String? avatarUrl;

  factory BlockedUser.fromJson(Map<String, dynamic> json) => BlockedUser(
        id: json['id'] as String,
        username: (json['username'] as String?) ?? '',
        avatarUrl: json['avatarUrl'] as String?,
      );
}

/// Un reporte, como lo ve quien modera.
class AdminReport {
  const AdminReport({
    required this.id,
    required this.status,
    required this.reason,
    required this.createdAt,
    required this.pendingReports,
    this.details,
    this.reporterUsername,
    this.userId,
    this.username,
    this.userActive = true,
    this.postId,
    this.postContent,
    this.postMedia = const [],
  });

  final String id;
  final String status;
  final String reason;
  final String? details;
  final DateTime createdAt;
  final int pendingReports;
  final String? reporterUsername;
  final String? userId;
  final String? username;
  final bool userActive;
  final String? postId;
  final String? postContent;
  final List<String> postMedia;

  bool get isPost => postId != null;

  factory AdminReport.fromJson(Map<String, dynamic> json) {
    final reporter = json['reporter'] as Map?;
    final user = json['user'] as Map?;
    final post = json['post'] as Map?;
    return AdminReport(
      id: json['id'] as String,
      status: (json['status'] as String?) ?? 'pending',
      reason: (json['reason'] as String?) ?? 'other',
      details: json['details'] as String?,
      createdAt: DateTime.tryParse('${json['createdAt']}')?.toLocal() ?? DateTime.now(),
      pendingReports: (json['pendingReports'] as num?)?.toInt() ?? 1,
      reporterUsername: reporter?['username'] as String?,
      userId: user?['id'] as String?,
      username: user?['username'] as String?,
      userActive: (user?['isActive'] as bool?) ?? true,
      postId: post?['id'] as String?,
      postContent: post?['content'] as String?,
      postMedia: ((post?['mediaUrls'] as List?) ?? const []).map((e) => '$e').toList(),
    );
  }
}

final moderationDataSourceProvider = Provider<ModerationDataSource>(
  (ref) => ModerationDataSource(ref.watch(networkDioProvider)),
);

/// Reportes y bloqueos.
class ModerationDataSource {
  ModerationDataSource(this._dio);
  final Dio _dio;

  Future<T> _call<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<void> report({
    String? postId,
    String? userId,
    required String reason,
    String? details,
  }) =>
      _call(() => _dio.post('/reports', data: {
            'postId': ?postId,
            'userId': ?userId,
            'reason': reason,
            if (details != null && details.trim().isNotEmpty)
              'details': details.trim(),
          }));

  Future<void> block(String userId) =>
      _call(() => _dio.post('/users/$userId/block'));

  Future<void> unblock(String userId) =>
      _call(() => _dio.delete('/users/$userId/block'));

  /// Reportes para revisar (solo admins).
  Future<List<AdminReport>> reports({String status = 'pending'}) => _call(() async {
        final res = await _dio.get('/reports', queryParameters: {'status': status, 'limit': 50});
        final list = res.data as List? ?? const [];
        return list
            .map((e) => AdminReport.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      });

  /// Decide sobre un reporte: dismiss, remove_post o suspend_user.
  Future<void> resolve(String reportId, String action) =>
      _call(() => _dio.patch('/reports/$reportId', data: {'action': action}));

  /// Reactiva una cuenta suspendida.
  Future<void> reactivate(String userId) =>
      _call(() => _dio.post('/reports/users/$userId/reactivate'));

  Future<List<BlockedUser>> blocked() => _call(() async {
        final res = await _dio.get('/users/me/blocks', queryParameters: {'limit': 100});
        final list = res.data as List? ?? const [];
        return list
            .map((e) => BlockedUser.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      });
}

/// Reportes pendientes, para el panel de moderación.
final adminReportsProvider = FutureProvider.autoDispose.family<List<AdminReport>, String>(
  (ref, status) => ref.watch(moderationDataSourceProvider).reports(status: status),
);

/// Cuentas bloqueadas, para la pantalla de ajustes.
final blockedUsersProvider = FutureProvider.autoDispose<List<BlockedUser>>(
  (ref) => ref.watch(moderationDataSourceProvider).blocked(),
);

/// Pide el motivo y envía el reporte de una publicación o una cuenta.
Future<void> showReportSheet(
  BuildContext context,
  WidgetRef ref, {
  String? postId,
  String? userId,
}) async {
  final reason = await showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.deepSpace,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              postId != null ? '¿Por qué reportas esta publicación?' : '¿Por qué reportas esta cuenta?',
              style: AppTypography.titleMedium.copyWith(color: AppColors.textPrimary),
            ),
          ),
          for (final entry in reportReasons.entries)
            ListTile(
              title: Text(entry.value),
              onTap: () => Navigator.of(ctx).pop(entry.key),
            ),
        ],
      ),
    ),
  );
  if (reason == null || !context.mounted) return;

  String? details;
  if (reason == 'other') {
    final controller = TextEditingController();
    details = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkMatter,
        title: const Text('Cuéntanos qué pasa'),
        content: TextField(
          controller: controller,
          maxLength: 500,
          maxLines: 4,
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text),
            child: const Text('Enviar'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (details == null || !context.mounted) return;
  }

  try {
    await ref.read(moderationDataSourceProvider).report(
          postId: postId,
          userId: userId,
          reason: reason,
          details: details,
        );
    if (context.mounted) showMessage(context, 'Gracias. Revisaremos el reporte.');
  } catch (e) {
    if (context.mounted) showError(context, e);
  }
}

/// Confirma y bloquea una cuenta. Devuelve true si quedó bloqueada.
Future<bool> confirmBlock(
  BuildContext context,
  WidgetRef ref, {
  required String userId,
  required String username,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.darkMatter,
      title: Text('¿Bloquear a @$username?'),
      content: const Text(
        'No verás sus publicaciones ni podrá escribirte, seguirte ni comentar '
        'lo tuyo. No le avisaremos. Puedes desbloquearla en Ajustes.',
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancelar')),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: TextButton.styleFrom(foregroundColor: AppColors.errorFlare),
          child: const Text('Bloquear'),
        ),
      ],
    ),
  );
  if (ok != true || !context.mounted) return false;
  try {
    await ref.read(moderationDataSourceProvider).block(userId);
    // Sus publicaciones salen de lo que ya está cargado.
    if (ref.read(feedControllerProvider.exists)) {
      ref.read(feedControllerProvider.notifier).removeWhere((p) => p.userId == userId);
    }
    ref.invalidate(userPostsProvider(userId));
    ref.invalidate(blockedUsersProvider);
    if (context.mounted) showMessage(context, 'Bloqueaste a @$username.');
    return true;
  } catch (e) {
    if (context.mounted) showError(context, e);
    return false;
  }
}
