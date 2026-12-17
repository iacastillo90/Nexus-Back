import 'package:geolocator/geolocator.dart';

/// Error de ubicación con un mensaje listo para mostrar.
class LocationException implements Exception {
  final String message;

  /// true cuando el usuario debe abrir los ajustes del sistema para arreglarlo.
  final bool needsSettings;

  /// true si son los ajustes de la app (permiso bloqueado), no los de ubicación.
  final bool appSettings;

  const LocationException(
    this.message, {
    this.needsSettings = false,
    this.appSettings = false,
  });

  @override
  String toString() => message;
}

/// Acceso a la ubicación del dispositivo (Geolocator).
class LocationDataSource {
  static const _settings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10,
  );

  /// Pide permiso si hace falta y devuelve la posición actual.
  Future<Position> getCurrentLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationException(
        'La ubicación del teléfono está desactivada. Actívala para ver qué hay cerca.',
        needsSettings: true,
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw const LocationException(
          'Necesitamos tu ubicación para mostrar publicaciones cercanas.',
        );
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(
        'El permiso de ubicación está bloqueado. Puedes activarlo en los ajustes de la app.',
        needsSettings: true,
        appSettings: true,
      );
    }

    return Geolocator.getCurrentPosition(locationSettings: _settings);
  }

  /// Posición en tiempo real (cada 10 m).
  Stream<Position> getLocationStream() =>
      Geolocator.getPositionStream(locationSettings: _settings);

  /// Abre los ajustes de ubicación o de la app, según el caso.
  Future<void> openSettings({bool app = false}) async {
    if (app) {
      await Geolocator.openAppSettings();
    } else {
      await Geolocator.openLocationSettings();
    }
  }
}
