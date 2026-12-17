import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexus_mobile/core/network/dio_provider.dart';
import 'package:nexus_mobile/core/services/socket_service.dart';
import '../../data/datasources/dreams_datasource.dart';
import '../../data/repositories/dreams_repository_impl.dart';
import '../../domain/repositories/dreams_repository.dart';
import '../../domain/entities/dream_entity.dart';
import '../../domain/entities/dream_contribution_entity.dart';

part 'dreams_providers.g.dart';

String _message(Object e) => e.toString().replaceFirst('Exception: ', '');

@riverpod
DreamsDataSource dreamsDataSource(Ref ref) =>
    DreamsDataSource(ref.watch(networkDioProvider));

@riverpod
DreamsRepository dreamsRepository(Ref ref) =>
    DreamsRepositoryImpl(dataSource: ref.watch(dreamsDataSourceProvider));

/// Lista de sueños (por estado, o todos salvo archivados si es null).
@riverpod
class DreamsList extends _$DreamsList {
  static const int _pageSize = 20;
  int _offset = 0;
  bool _hasMore = true;
  bool _loadingMore = false;

  bool get hasMore => _hasMore;

  @override
  Future<List<DreamEntity>> build({DreamStatus? status}) {
    _offset = 0;
    _hasMore = true;
    return _page(0);
  }

  Future<List<DreamEntity>> _page(int offset) async {
    final dreams = await ref.read(dreamsRepositoryProvider).getDreams(
          status: status,
          offset: offset,
          limit: _pageSize,
        );
    _offset = offset + dreams.length;
    _hasMore = dreams.length >= _pageSize;
    return dreams;
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (!_hasMore || _loadingMore || current == null) return;
    _loadingMore = true;
    try {
      final more = await _page(_offset);
      state = AsyncData([...current, ...more]);
    } catch (_) {
      // Se mantiene lo cargado; el próximo scroll lo intenta de nuevo.
    } finally {
      _loadingMore = false;
    }
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }

  /// Refleja en la lista un cambio hecho en el detalle.
  void replace(DreamEntity dream) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData([
      for (final d in current) d.id == dream.id ? dream : d,
    ]);
  }
}

/// Crea un sueño y devuelve el creado, o lanza un error legible.
@riverpod
class DreamCreator extends _$DreamCreator {
  @override
  FutureOr<DreamEntity?> build() => null;

  Future<DreamEntity?> create({
    required String title,
    required String description,
    required int maxContributions,
    List<String> tags = const [],
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref
        .read(dreamsRepositoryProvider)
        .createDream(
          title: title,
          description: description,
          maxContributions: maxContributions,
          tags: tags,
        ));
    if (state.hasValue && state.value != null) {
      ref.invalidate(dreamsListProvider);
    }
    return state.value;
  }
}

/// Detalle de un sueño. Escucha la sala en tiempo real para recibir la
/// narración cuando la IA integra nuevos aportes.
@riverpod
class DreamDetail extends _$DreamDetail {
  @override
  Future<DreamEntity> build(String dreamId) async {
    final socket = ref.watch(socketServiceProvider);
    void onUpdated(dynamic data) {
      if (data is! Map || data['dreamId'] != dreamId) return;
      final text = (data['newState'] is Map) ? data['newState']['text'] : null;
      final current = state.value;
      if (text is String && current != null) {
        state = AsyncData(current.copyWith(narrative: text));
      }
    }

    socket.on('dream:updated', onUpdated);
    socket.joinRoom('dream:$dreamId', 'join:dream', dreamId);
    ref.onDispose(() {
      socket.off('dream:updated', onUpdated);
      socket.leaveRoom('dream:$dreamId', 'leave:dream', dreamId);
    });

    return ref.read(dreamsRepositoryProvider).getDream(dreamId);
  }

  Future<void> refresh() async {
    final fresh = await AsyncValue.guard(
        () => ref.read(dreamsRepositoryProvider).getDream(dreamId));
    if (fresh.hasValue || state.value == null) state = fresh;
  }

  /// Me gusta optimista. Devuelve un error legible o null.
  Future<String?> toggleLike() async {
    final dream = state.value;
    if (dream == null) return null;
    state = AsyncData(dream.copyWith(
      isLiked: !dream.isLiked,
      likeCount: dream.likeCount + (dream.isLiked ? -1 : 1),
    ));
    try {
      final r = await ref.read(dreamsRepositoryProvider).toggleDreamLike(dreamId);
      final now = state.value!.copyWith(isLiked: r.liked, likeCount: r.likeCount);
      state = AsyncData(now);
      _syncLists(now);
      return null;
    } catch (e) {
      state = AsyncData(dream);
      return _message(e);
    }
  }

  /// Solo quien lo creó. Devuelve un error legible o null.
  Future<String?> archive() async {
    try {
      final archived =
          await ref.read(dreamsRepositoryProvider).archiveDream(dreamId);
      state = AsyncData(archived);
      ref.invalidate(dreamsListProvider);
      return null;
    } catch (e) {
      return _message(e);
    }
  }

  /// Ajusta el contador tras un aporte propio sin volver a pedir el sueño.
  void contributionAdded() {
    final dream = state.value;
    if (dream == null) return;
    final count = dream.currentContributions + 1;
    final done = count >= dream.maxContributions;
    final now = dream.copyWith(
      currentContributions: count,
      status: done ? DreamStatus.completed : dream.status,
    );
    state = AsyncData(now);
    _syncLists(now);
  }

  void _syncLists(DreamEntity dream) {
    for (final s in [null, DreamStatus.active, DreamStatus.completed]) {
      if (ref.read(dreamsListProvider(status: s).exists)) {
        ref.read(dreamsListProvider(status: s).notifier).replace(dream);
      }
    }
  }
}

/// Aportes de un sueño, en orden.
@riverpod
class DreamContributions extends _$DreamContributions {
  @override
  Future<List<DreamContributionEntity>> build(String dreamId) =>
      ref.read(dreamsRepositoryProvider).getDreamContributions(dreamId);

  /// Envía un aporte. Devuelve un error legible o null.
  Future<String?> addContribution(String content) async {
    try {
      final created = await ref
          .read(dreamsRepositoryProvider)
          .addContribution(dreamId: dreamId, content: content);
      final current = state.value ?? const [];
      state = AsyncData([...current, created]);
      ref.read(dreamDetailProvider(dreamId).notifier).contributionAdded();
      return null;
    } catch (e) {
      return _message(e);
    }
  }

  /// Me gusta optimista en un aporte.
  Future<void> likeContribution(String contributionId) async {
    final before = state.value;
    if (before == null) return;
    DreamContributionEntity flip(DreamContributionEntity c) => c.copyWith(
          isLiked: !c.isLiked,
          likeCount: c.likeCount + (c.isLiked ? -1 : 1),
        );
    state = AsyncData([
      for (final c in before) c.id == contributionId ? flip(c) : c,
    ]);
    try {
      final r = await ref
          .read(dreamsRepositoryProvider)
          .toggleContributionLike(contributionId);
      state = AsyncData([
        for (final c in state.value ?? before)
          c.id == contributionId
              ? c.copyWith(isLiked: r.liked, likeCount: r.likeCount)
              : c,
      ]);
    } catch (_) {
      state = AsyncData(before);
    }
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}
