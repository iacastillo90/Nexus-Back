import 'package:nexus_mobile/core/network/dio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../content/presentation/providers/content_providers.dart';
import '../../data/datasources/profile_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/karma_entity.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';

part 'profile_providers.g.dart';

@riverpod
ProfileDataSource profileDataSource(Ref ref) {
  return ProfileDataSource(ref.watch(networkDioProvider));
}

@riverpod
ProfileRepository profileRepository(Ref ref) {
  return ProfileRepositoryImpl(
    profileDataSource: ref.watch(profileDataSourceProvider),
  );
}

/// Perfil de la persona que usa la app.
@riverpod
class CurrentProfile extends _$CurrentProfile {
  @override
  Future<ProfileEntity> build() => _load();

  Future<ProfileEntity> _load() async {
    final result = await ref.read(profileRepositoryProvider).getCurrentProfile();
    return result.fold((failure) => throw Exception(failure.message), (p) => p);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }

  /// Guarda los cambios. Devuelve el mensaje de error, o null si salió bien.
  Future<String?> updateProfile({
    String? bio,
    String? location,
    String? website,
    String? avatarUrl,
    String? coverImageUrl,
  }) async {
    final result = await ref.read(profileRepositoryProvider).updateProfile(
          bio: bio,
          location: location,
          website: website,
          avatarUrl: avatarUrl,
          coverImageUrl: coverImageUrl,
        );
    return result.fold((failure) => failure.message, (updated) {
      state = AsyncData(updated);
      return null;
    });
  }

  /// Sube una imagen y la deja como foto de perfil o portada.
  /// Devuelve el mensaje de error, o null si salió bien.
  Future<String?> uploadImage(String filePath, {bool cover = false}) async {
    final upload = await ref.read(contentRepositoryProvider).uploadMedia(
          filePath: filePath,
          type: 'image',
        );
    return upload.fold(
      (failure) => failure.message,
      (media) => cover
          ? updateProfile(coverImageUrl: media.url)
          : updateProfile(avatarUrl: media.url),
    );
  }
}

/// Perfil de otra persona, con seguir y dejar de seguir.
@riverpod
class UserProfile extends _$UserProfile {
  @override
  Future<ProfileEntity> build(String userId) => _load();

  Future<ProfileEntity> _load() async {
    final result = await ref.read(profileRepositoryProvider).getProfile(userId);
    return result.fold((failure) => throw Exception(failure.message), (p) => p);
  }

  /// Cambia seguir/dejar de seguir. Devuelve el error, o null si salió bien.
  Future<String?> toggleFollow() async {
    final current = state.value;
    if (current == null) return null;
    final following = current.isFollowing ?? false;

    state = AsyncData(current.copyWith(
      isFollowing: !following,
      followersCount: current.followersCount + (following ? -1 : 1),
    ));

    final repo = ref.read(profileRepositoryProvider);
    final result = following ? await repo.unfollowUser(userId) : await repo.followUser(userId);
    return result.fold((failure) {
      state = AsyncData(current);
      return failure.message;
    }, (_) => null);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }
}

/// Detalle del karma de una persona.
@riverpod
Future<KarmaEntity> karmaDetails(Ref ref, String userId) async {
  final result = await ref.read(profileRepositoryProvider).getKarmaDetails(userId);
  return result.fold((failure) => throw Exception(failure.message), (k) => k);
}
