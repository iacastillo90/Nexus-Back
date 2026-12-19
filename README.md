# Nexus

Red social con capas de realidad aumentada por ubicación, karma por
autenticidad, voz propia, mentores con IA y proyectos en grupo ("sueños").

## Estructura

```text
app_mobile/          App en Flutter (Android e iOS)
back/                API en Node.js 20 + Express 5, MySQL 8, Redis Stack, Socket.IO
deploy/              Nginx con TLS y copias de seguridad
docker-compose.yml   API, migraciones, MySQL y Redis en un servidor
DEPLOY.md            Paso a paso para producción
```

## Backend

Necesita Node.js 20, MySQL 8 y Redis Stack (la búsqueda vectorial usa
RediSearch).

```bash
cd back
cp .env.example .env   # al menos DB_* y JWT_SECRET
npm ci
npm run db:create && npm run db:migrate && npm run db:seed
npm run dev
```

Pruebas (base `nexus_test` con migraciones aplicadas):

```bash
npm run lint
npm test
```

El contrato de la API está en `back/docs/openapi.yaml`; una prueba exige
que cada ruta esté documentada.

## App

```bash
cd app_mobile
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000/api/v1 --dart-define=SOCKET_URL=http://10.0.2.2:3000
```

Más detalles en `app_mobile/README.md`.

## Arquitectura

Ver [Docs/ARCHITECTURE.md](Docs/ARCHITECTURE.md): módulos, reglas de
visibilidad, moderación, límites y baja de cuenta.

## Producción

Ver [DEPLOY.md](DEPLOY.md).

## Seguridad

- Variables de entorno validadas al arrancar (`envalid`); en producción la API
  no arranca con secretos débiles o faltantes.
- Sesiones con token de acceso corto y renovación rotativa.
- Los secretos (IA, Cloudinary, correo) solo viven en el servidor; la app pide
  firmas y respuestas a la API.
- La app usa FreeRASP contra apps modificadas o código inyectado.
- La CI revisa lint, migraciones (ida y vuelta), pruebas, auditoría de
  dependencias, la imagen Docker y la app (análisis, pruebas y APK).
