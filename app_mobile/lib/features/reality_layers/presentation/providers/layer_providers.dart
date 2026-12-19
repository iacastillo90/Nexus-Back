import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:nexus_mobile/core/network/dio_provider.dart';
import '../../data/datasources/layer_datasource.dart';
import '../../data/datasources/geo_post_datasource.dart';
import '../../data/datasources/location_datasource.dart';
import '../../data/repositories/layer_repository_impl.dart';
import '../../domain/repositories/layer_repository.dart';
import '../../domain/entities/reality_layer_entity.dart';
import '../../domain/entities/geo_post_entity.dart';

part 'layer_providers.g.dart';

/// Layer datasource provider
@riverpod
LayerDataSource layerDataSource(Ref ref) {
  return LayerDataSource();
}

/// Geo post datasource provider
@riverpod
GeoPostDataSource geoPostDataSource(Ref ref) {
  return GeoPostDataSource(ref.watch(networkDioProvider));
}

/// Location datasource provider
@riverpod
LocationDataSource locationDataSource(Ref ref) {
  return LocationDataSource();
}

/// Layer repository provider
@riverpod
LayerRepository layerRepository(Ref ref) {
  return LayerRepositoryImpl(
    layerDataSource: ref.watch(layerDataSourceProvider),
    geoPostDataSource: ref.watch(geoPostDataSourceProvider),
  );
}

/// Capas que se muestran: el catálogo local (nombre, color e ícono),
/// recortado a las que el servidor acepta hoy.
@riverpod
class RealityLayers extends _$RealityLayers {
  @override
  List<RealityLayerEntity> build() {
    final local = ref.watch(layerDataSourceProvider).getLayers();
    _syncWithServer(local);
    return local;
  }

  Future<void> _syncWithServer(List<RealityLayerEntity> local) async {
    try {
      final res = await ref.read(networkDioProvider).get('/layers');
      final ids = ((res.data as List?) ?? const []).map((e) => '$e').toSet();
      if (ids.isEmpty || !ref.mounted) return;
      state = local.where((l) => ids.contains(l.id)).toList();
    } catch (_) {
      // Sin red se usa el catálogo local.
    }
  }
}

/// Selected layer provider
@riverpod
class SelectedLayer extends _$SelectedLayer {
  @override
  String? build() {
    return null; // null = all layers
  }

  void selectLayer(String? layerId) {
    state = layerId;
  }
}

/// Map radius provider (in km)
@riverpod
class MapRadius extends _$MapRadius {
  @override
  double build() {
    return 5.0; // 5 km por defecto
  }

  void setRadius(double radiusKm) {
    state = radiusKm;
  }
}

/// User location provider
@riverpod
class UserLocation extends _$UserLocation {
  @override
  Future<Position> build() async {
    return await ref.read(locationDataSourceProvider).getCurrentLocation();
  }

}

/// Publicaciones cercanas para la capa y el radio elegidos.
///
/// Una sola llamada: el backend acepta la capa 'all'.
/// Los errores de ubicación o de red se propagan para que la UI los muestre.
@riverpod
class GeoPosts extends _$GeoPosts {
  @override
  Future<List<GeoPostEntity>> build() async {
    final layer = ref.watch(selectedLayerProvider) ?? 'all';
    final radiusKm = ref.watch(mapRadiusProvider);
    final position = await ref.watch(userLocationProvider.future);

    final result = await ref.read(layerRepositoryProvider).getGeoPosts(
          layerId: layer,
          latitude: position.latitude,
          longitude: position.longitude,
          radiusKm: radiusKm,
        );
    return result.fold((f) => throw Exception(f.message), (posts) => posts);
  }

  /// Vuelve a pedir la ubicación y las publicaciones.
  Future<void> refresh() async {
    ref.invalidate(userLocationProvider);
    ref.invalidateSelf();
    await future;
  }

  /// Publica en la ubicación actual. Devuelve un error legible o null.
  Future<String?> publishHere({
    required String content,
    required String realityLayer,
    String? locationName,
  }) async {
    try {
      final position = await ref.read(userLocationProvider.future);
      final result = await ref.read(layerRepositoryProvider).createGeoPost(
            content: content,
            realityLayer: realityLayer,
            latitude: position.latitude,
            longitude: position.longitude,
            locationName: locationName,
          );
      final String? error = result.fold((f) => f.message, (_) {
        ref.invalidateSelf();
        return null;
      });
      return error;
    } catch (e) {
      return e.toString().replaceFirst('Exception: ', '');
    }
  }
}
