# Nexus (app)

App de Nexus en Flutter para Android e iOS.

## Desarrollo

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000/api/v1 --dart-define=SOCKET_URL=http://10.0.2.2:3000
```

La configuración se pasa con `--dart-define` o `--dart-define-from-file`
(ver `lib/core/config/app_config.dart`): `API_BASE_URL`, `SOCKET_URL`, `TERMS_URL`,
`PRIVACY_URL`, claves públicas de RevenueCat, `SIGNING_CERT_HASH`, etc.

## Pruebas

```bash
flutter analyze
flutter test
```

## Publicar

```bash
./build_release.sh android --dart-define-from-file=prod.json
./build_release.sh ios --dart-define-from-file=prod.json
```

- Android firma con `android/key.properties` (fuera de git). Sin ese archivo
  la versión release usa la clave de depuración y no sirve para la tienda.
- Firebase necesita `android/app/google-services.json` e
  `ios/Runner/GoogleService-Info.plist`. Sin ellos la app funciona, sin avisos
  push ni reporte de errores.
- El identificador de la app es `com.nexus.app` en Android, iOS y `APP_ID`.

Las fuentes Rajdhani e Inter están en `assets/fonts` con su licencia OFL.
