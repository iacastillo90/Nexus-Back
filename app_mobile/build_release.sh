#!/usr/bin/env bash
# Compila la app para publicar en las tiendas.
#
# Uso:  ./build_release.sh android|ios  --dart-define-from-file=prod.json
#
# prod.json (fuera de git) lleva API_BASE_URL, SOCKET_URL, TERMS_URL, PRIVACY_URL, claves
# públicas de RevenueCat, SIGNING_CERT_HASH, etc. Ver lib/core/config/app_config.dart.
# Android firma con android/key.properties si existe.
set -euo pipefail

cd "$(dirname "$0")"
platform="${1:-android}"
shift || true

flutter pub get
dart run build_runner build --delete-conflicting-outputs

case "$platform" in
  android)
    flutter build appbundle --release --obfuscate \
      --split-debug-info=build/symbols/android "$@"
    echo "Listo: build/app/outputs/bundle/release/app-release.aab"
    ;;
  ios)
    flutter build ipa --release --obfuscate \
      --split-debug-info=build/symbols/ios "$@"
    echo "Listo: build/ios/ipa/"
    ;;
  *)
    echo "Plataforma desconocida: $platform (usa android o ios)" >&2
    exit 1
    ;;
esac
