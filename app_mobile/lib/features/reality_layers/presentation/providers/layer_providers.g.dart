// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layer_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Layer datasource provider

@ProviderFor(layerDataSource)
final layerDataSourceProvider = LayerDataSourceProvider._();

/// Layer datasource provider

final class LayerDataSourceProvider
    extends
        $FunctionalProvider<LayerDataSource, LayerDataSource, LayerDataSource>
    with $Provider<LayerDataSource> {
  /// Layer datasource provider
  LayerDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'layerDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$layerDataSourceHash();

  @$internal
  @override
  $ProviderElement<LayerDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LayerDataSource create(Ref ref) {
    return layerDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LayerDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LayerDataSource>(value),
    );
  }
}

String _$layerDataSourceHash() => r'4d1864a258c1becc795aca02adbfbbe3ab08786c';

/// Geo post datasource provider

@ProviderFor(geoPostDataSource)
final geoPostDataSourceProvider = GeoPostDataSourceProvider._();

/// Geo post datasource provider

final class GeoPostDataSourceProvider
    extends
        $FunctionalProvider<
          GeoPostDataSource,
          GeoPostDataSource,
          GeoPostDataSource
        >
    with $Provider<GeoPostDataSource> {
  /// Geo post datasource provider
  GeoPostDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geoPostDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geoPostDataSourceHash();

  @$internal
  @override
  $ProviderElement<GeoPostDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GeoPostDataSource create(Ref ref) {
    return geoPostDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GeoPostDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GeoPostDataSource>(value),
    );
  }
}

String _$geoPostDataSourceHash() => r'db0526221b9c19ccd6885ae3133d0f4969f31c69';

/// Location datasource provider

@ProviderFor(locationDataSource)
final locationDataSourceProvider = LocationDataSourceProvider._();

/// Location datasource provider

final class LocationDataSourceProvider
    extends
        $FunctionalProvider<
          LocationDataSource,
          LocationDataSource,
          LocationDataSource
        >
    with $Provider<LocationDataSource> {
  /// Location datasource provider
  LocationDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationDataSourceHash();

  @$internal
  @override
  $ProviderElement<LocationDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocationDataSource create(Ref ref) {
    return locationDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocationDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocationDataSource>(value),
    );
  }
}

String _$locationDataSourceHash() =>
    r'269c177dc9c181393cbcb5fd0b2429cc67a8e19b';

/// Layer repository provider

@ProviderFor(layerRepository)
final layerRepositoryProvider = LayerRepositoryProvider._();

/// Layer repository provider

final class LayerRepositoryProvider
    extends
        $FunctionalProvider<LayerRepository, LayerRepository, LayerRepository>
    with $Provider<LayerRepository> {
  /// Layer repository provider
  LayerRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'layerRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$layerRepositoryHash();

  @$internal
  @override
  $ProviderElement<LayerRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LayerRepository create(Ref ref) {
    return layerRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LayerRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LayerRepository>(value),
    );
  }
}

String _$layerRepositoryHash() => r'9ea293aa5a478f3151ea722269b354f590eada6d';

/// Capas que se muestran: el catálogo local (nombre, color e ícono),
/// recortado a las que el servidor acepta hoy.

@ProviderFor(RealityLayers)
final realityLayersProvider = RealityLayersProvider._();

/// Capas que se muestran: el catálogo local (nombre, color e ícono),
/// recortado a las que el servidor acepta hoy.
final class RealityLayersProvider
    extends $NotifierProvider<RealityLayers, List<RealityLayerEntity>> {
  /// Capas que se muestran: el catálogo local (nombre, color e ícono),
  /// recortado a las que el servidor acepta hoy.
  RealityLayersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'realityLayersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$realityLayersHash();

  @$internal
  @override
  RealityLayers create() => RealityLayers();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<RealityLayerEntity> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<RealityLayerEntity>>(value),
    );
  }
}

String _$realityLayersHash() => r'90961299c16f102c52b55c5c380d3e68a3e847f7';

/// Capas que se muestran: el catálogo local (nombre, color e ícono),
/// recortado a las que el servidor acepta hoy.

abstract class _$RealityLayers extends $Notifier<List<RealityLayerEntity>> {
  List<RealityLayerEntity> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<List<RealityLayerEntity>, List<RealityLayerEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<RealityLayerEntity>, List<RealityLayerEntity>>,
              List<RealityLayerEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Selected layer provider

@ProviderFor(SelectedLayer)
final selectedLayerProvider = SelectedLayerProvider._();

/// Selected layer provider
final class SelectedLayerProvider
    extends $NotifierProvider<SelectedLayer, String?> {
  /// Selected layer provider
  SelectedLayerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedLayerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedLayerHash();

  @$internal
  @override
  SelectedLayer create() => SelectedLayer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$selectedLayerHash() => r'19421588114ba4e760cc132c24e208988f192574';

/// Selected layer provider

abstract class _$SelectedLayer extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Map radius provider (in km)

@ProviderFor(MapRadius)
final mapRadiusProvider = MapRadiusProvider._();

/// Map radius provider (in km)
final class MapRadiusProvider extends $NotifierProvider<MapRadius, double> {
  /// Map radius provider (in km)
  MapRadiusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapRadiusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapRadiusHash();

  @$internal
  @override
  MapRadius create() => MapRadius();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double>(value),
    );
  }
}

String _$mapRadiusHash() => r'6ffa694f17d42995933293260713d95fe439f234';

/// Map radius provider (in km)

abstract class _$MapRadius extends $Notifier<double> {
  double build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double, double>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double, double>,
              double,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// User location provider

@ProviderFor(UserLocation)
final userLocationProvider = UserLocationProvider._();

/// User location provider
final class UserLocationProvider
    extends $AsyncNotifierProvider<UserLocation, Position> {
  /// User location provider
  UserLocationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userLocationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userLocationHash();

  @$internal
  @override
  UserLocation create() => UserLocation();
}

String _$userLocationHash() => r'612b4f939d5f5eccc635ebf8b78b7a4530c36d8f';

/// User location provider

abstract class _$UserLocation extends $AsyncNotifier<Position> {
  FutureOr<Position> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Position>, Position>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Position>, Position>,
              AsyncValue<Position>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Publicaciones cercanas para la capa y el radio elegidos.
///
/// Una sola llamada: el backend acepta la capa 'all'.
/// Los errores de ubicación o de red se propagan para que la UI los muestre.

@ProviderFor(GeoPosts)
final geoPostsProvider = GeoPostsProvider._();

/// Publicaciones cercanas para la capa y el radio elegidos.
///
/// Una sola llamada: el backend acepta la capa 'all'.
/// Los errores de ubicación o de red se propagan para que la UI los muestre.
final class GeoPostsProvider
    extends $AsyncNotifierProvider<GeoPosts, List<GeoPostEntity>> {
  /// Publicaciones cercanas para la capa y el radio elegidos.
  ///
  /// Una sola llamada: el backend acepta la capa 'all'.
  /// Los errores de ubicación o de red se propagan para que la UI los muestre.
  GeoPostsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geoPostsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geoPostsHash();

  @$internal
  @override
  GeoPosts create() => GeoPosts();
}

String _$geoPostsHash() => r'1f4240e4569749ecb1cd18d913d653e274e05f7e';

/// Publicaciones cercanas para la capa y el radio elegidos.
///
/// Una sola llamada: el backend acepta la capa 'all'.
/// Los errores de ubicación o de red se propagan para que la UI los muestre.

abstract class _$GeoPosts extends $AsyncNotifier<List<GeoPostEntity>> {
  FutureOr<List<GeoPostEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<GeoPostEntity>>, List<GeoPostEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<GeoPostEntity>>, List<GeoPostEntity>>,
              AsyncValue<List<GeoPostEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
