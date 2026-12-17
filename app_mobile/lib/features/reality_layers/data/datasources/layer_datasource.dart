import '../../domain/entities/reality_layer_entity.dart';

/// Capas de realidad disponibles. Deben coincidir con LAYERS del backend.
class LayerDataSource {
  List<RealityLayerEntity> getLayers() {
    return [
      const RealityLayerEntity(
        id: 'tech',
        name: 'Tecnología',
        description: 'Tecnología, innovación y lo digital',
        icon: '🔧',
        colorHex: '#00D9FF', // Cyan
      ),
      const RealityLayerEntity(
        id: 'art',
        name: 'Arte',
        description: 'Expresión creativa y arte digital',
        icon: '🎨',
        colorHex: '#FF006E', // Pink
      ),
      const RealityLayerEntity(
        id: 'science',
        name: 'Ciencia',
        description: 'Descubrimientos e investigación',
        icon: '🧬',
        colorHex: '#B026FF', // Purple
      ),
      const RealityLayerEntity(
        id: 'underground',
        name: 'Underground',
        description: 'Escena alternativa y lo que no sale en el mapa',
        icon: '🔐',
        colorHex: '#00FF85', // Green
      ),
      const RealityLayerEntity(
        id: 'social',
        name: 'Social',
        description: 'Comunidad, eventos y encuentros',
        icon: '👥',
        colorHex: '#FF9500', // Orange
      ),
    ];
  }

  RealityLayerEntity? getLayerById(String id) {
    for (final layer in getLayers()) {
      if (layer.id == id) return layer;
    }
    return null;
  }
}
