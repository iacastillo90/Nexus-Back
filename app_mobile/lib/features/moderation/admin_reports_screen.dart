import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../core/utils/time_format.dart';
import '../../core/widgets/state_views.dart';
import 'moderation.dart';

/// Panel de moderación: reportes pendientes y qué hacer con cada uno.
/// Solo se muestra a cuentas con rol admin; el servidor lo exige igual.
class AdminReportsScreen extends ConsumerStatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  ConsumerState<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends ConsumerState<AdminReportsScreen> {
  static const _tabs = {'pending': 'Pendientes', 'reviewed': 'Descartados', 'resolved': 'Resueltos'};
  String _status = 'pending';
  final Set<String> _busy = {};

  Future<void> _act(AdminReport report, String action) async {
    final confirm = await _confirm(report, action);
    if (confirm != true || !mounted) return;
    setState(() => _busy.add(report.id));
    try {
      await ref.read(moderationDataSourceProvider).resolve(report.id, action);
      ref.invalidate(adminReportsProvider);
      if (mounted) showMessage(context, _done[action]!);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy.remove(report.id));
    }
  }

  Future<void> _reactivate(AdminReport report) async {
    setState(() => _busy.add(report.id));
    try {
      await ref.read(moderationDataSourceProvider).reactivate(report.userId!);
      ref.invalidate(adminReportsProvider);
      if (mounted) showMessage(context, 'La cuenta @${report.username} está activa otra vez.');
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy.remove(report.id));
    }
  }

  static const _done = {
    'dismiss': 'Reporte descartado.',
    'remove_post': 'Publicación borrada.',
    'suspend_user': 'Cuenta suspendida.',
  };

  Future<bool?> _confirm(AdminReport report, String action) {
    if (action == 'dismiss') return Future.value(true);
    final remove = action == 'remove_post';
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkMatter,
        title: Text(remove ? '¿Borrar la publicación?' : '¿Suspender a @${report.username}?'),
        content: Text(
          remove
              ? 'Se borra para todos y no se puede recuperar.'
              : 'No podrá entrar y sus publicaciones dejarán de verse. Puedes reactivarla después.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.errorFlare),
            child: Text(remove ? 'Borrar' : 'Suspender'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reports = ref.watch(adminReportsProvider(_status));
    return Scaffold(
      backgroundColor: AppColors.voidBlack,
      appBar: AppBar(
        title: const Text('Moderación'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Wrap(
              spacing: 8,
              children: [
                for (final entry in _tabs.entries)
                  ChoiceChip(
                    label: Text(entry.value),
                    selected: _status == entry.key,
                    onSelected: (_) => setState(() => _status = entry.key),
                  ),
              ],
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(adminReportsProvider(_status)),
        child: reports.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(adminReportsProvider(_status))),
          data: (items) => items.isEmpty
              ? ListView(children: [
                  EmptyView(
                    icon: Icons.verified_user_outlined,
                    title: _status == 'pending' ? 'No hay reportes pendientes' : 'Nada por aquí',
                    message: _status == 'pending' ? 'Cuando alguien reporte algo, aparecerá aquí.' : null,
                  ),
                ])
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) => _ReportCard(
                    report: items[i],
                    busy: _busy.contains(items[i].id),
                    onAction: _status == 'pending' ? (action) => _act(items[i], action) : null,
                    onReactivate: items[i].userId != null && !items[i].userActive
                        ? () => _reactivate(items[i])
                        : null,
                  ),
                ),
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.report, required this.busy, this.onAction, this.onReactivate});

  final AdminReport report;
  final bool busy;
  final void Function(String action)? onAction;
  final VoidCallback? onReactivate;

  @override
  Widget build(BuildContext context) {
    final reason = reportReasons[report.reason] ?? report.reason;
    final secondary = AppTypography.bodySmall.copyWith(color: AppColors.textSecondary);
    return Card(
      color: AppColors.darkMatter,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(report.isPost ? Icons.article_outlined : Icons.person_outline,
                    size: 18, color: AppColors.warningPulse),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(reason,
                      style: AppTypography.titleSmall.copyWith(color: AppColors.textPrimary)),
                ),
                if (report.pendingReports > 1)
                  Text('${report.pendingReports} reportes', style: secondary),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              [
                if (report.username != null) '@${report.username}',
                if (!report.userActive) 'suspendida',
                shortDate(report.createdAt),
                if (report.reporterUsername != null) 'reportó @${report.reporterUsername}',
              ].join(' · '),
              style: secondary,
            ),
            if (report.details != null) ...[
              const SizedBox(height: 8),
              Text('“${report.details}”', style: secondary.copyWith(fontStyle: FontStyle.italic)),
            ],
            if (report.postContent != null && report.postContent!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.carbonFiber,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(report.postContent!,
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary)),
              ),
            ],
            if (report.postMedia.isNotEmpty) ...[
              const SizedBox(height: 8),
              SizedBox(
                height: 72,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: report.postMedia.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, i) => ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: CachedNetworkImage(
                      imageUrl: report.postMedia[i],
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => const SizedBox(
                        width: 72,
                        child: Icon(Icons.videocam_outlined, color: AppColors.textTertiary),
                      ),
                    ),
                  ),
                ),
              ),
            ],
            if (onAction != null || onReactivate != null) ...[
              const SizedBox(height: 12),
              if (busy)
                const LinearProgressIndicator()
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    if (onAction != null) ...[
                      OutlinedButton(onPressed: () => onAction!('dismiss'), child: const Text('Descartar')),
                      if (report.isPost)
                        OutlinedButton(
                          onPressed: () => onAction!('remove_post'),
                          style: OutlinedButton.styleFrom(foregroundColor: AppColors.errorFlare),
                          child: const Text('Borrar publicación'),
                        ),
                      if (report.userActive)
                        OutlinedButton(
                          onPressed: () => onAction!('suspend_user'),
                          style: OutlinedButton.styleFrom(foregroundColor: AppColors.errorFlare),
                          child: const Text('Suspender cuenta'),
                        ),
                    ],
                    if (onReactivate != null)
                      TextButton(onPressed: onReactivate, child: const Text('Reactivar cuenta')),
                  ],
                ),
            ],
          ],
        ),
      ),
    );
  }
}
