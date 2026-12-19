# Arquitectura de Nexus

Este documento describe cómo está armado Nexus hoy. El contrato exacto de
cada ruta está en `back/docs/openapi.yaml`, y una prueba exige que cada
ruta del servidor esté documentada ahí.

## Piezas

```text
App Flutter ──HTTPS──▶ Nginx (TLS) ──▶ API Express ──▶ MySQL 8
     │                                   │  │
     └────────WebSocket (Socket.IO)──────┘  └──▶ Redis Stack (caché, búsqueda,
                                                 límites, salas de socket)
API ──▶ Cloudinary (archivos), OpenAI / Gemini (texto), ElevenLabs (voz),
        RevenueCat (Premium, por webhook), SMTP (correo)
```

- **App** (`app_mobile/`): Flutter con Riverpod, go_router y Dio. No guarda
  secretos: pide firmas de subida y respuestas de IA a la API.
- **API** (`back/`): Node.js 20, Express 5, Sequelize sobre MySQL, zod para
  validar entradas y envalid para la configuración.
- **Despliegue** (`deploy/`, `docker-compose.yml`, `DEPLOY.md`): un servidor
  con Nginx, la API, las migraciones, MySQL y Redis.

## Backend por módulos

Todo vive bajo `/api/v1`. Cada módulo tiene sus rutas, controlador y
servicio en `back/src/modules/<módulo>`.

| Módulo | Rutas | Qué hace |
|---|---|---|
| auth | `/auth` | Registro, ingreso, renovación de sesión, recuperación y verificación de correo |
| users | `/users` | Perfil, seguidores, publicaciones de un usuario, bloqueos, baja de cuenta |
| content | `/posts`, `/feed`, `/dreams`, `/challenges` | Publicaciones, feed, sueños (proyectos en grupo) y desafíos |
| social | `/comments`, `/reports`, `/layers` | Comentarios, reportes y panel de moderación, capas de realidad |
| search | `/search` | Personas, publicaciones (texto y semántica) y etiquetas |
| communications | `/voice`, `/audio`, `/vibes`, `/graph`, `/echo` | Voz clonada, audio de publicaciones, tono emocional, grafo social, predicción de alcance |
| chat | `/conversations`, `/messages` | Mensajes directos (también por socket) |
| notifications | `/notifications` | Avisos dentro de la app |
| media | `/media` | Firmas para subir a Cloudinary y borrado de archivos propios |
| assist | `/assist` | Respuestas de IA que antes hacía la app con claves propias |
| payments | `/payments` | Webhook de RevenueCat; Premium solo cambia por ese webhook |
| verification | `/verify` | Huella de contenido (Content DNA) para comprobar el origen |
| share | `/post/:id`, `/u/:id`, `/.well-known/*` | Enlaces compartidos y verificación de dominio para Android e iOS |

`/graph` y `/echo` funcionan y tienen pruebas, pero la app todavía no los usa.

## Reglas que cruzan módulos

**Sesiones.** Token de acceso de 15 minutos y token de renovación rotativo
guardado con hash. Cambiar la contraseña, suspender una cuenta o borrarla
revoca todas las sesiones. Al suspender o borrar una cuenta, además, su
token de acceso deja de valer al instante (`modules/auth/accessBlock.js`,
en Redis) y se cierran sus sockets.

**Visibilidad de publicaciones** (`modules/content/visibility.js`).
`PUBLIC` la ve cualquiera con sesión, `FOLLOWERS` el autor y quienes lo
siguen, `PRIVATE` solo el autor. Las publicaciones de cuentas suspendidas
solo las ve su autor. Se aplica en el feed, el perfil, la búsqueda, el mapa,
los guardados, los comentarios, los me gusta, los reportes y el audio. Solo
las públicas se anuncian por socket y entran en tendencias y etiquetas.

**Bloqueos.** Quien bloquea y quien es bloqueado dejan de verse en todas
las listas, y se cortan los seguimientos entre ambos.

**Moderación.** Cualquiera reporta una publicación o una cuenta. Un admin
o un moderador ve los reportes en `/reports` (en la app: Ajustes >
Moderación) y puede
descartarlos, borrar la publicación o suspender la cuenta. Una cuenta
suspendida no puede entrar ni renovar su sesión, y se puede reactivar.

**Límites de peticiones** (`middleware/rateLimit.js`). Por IP, con
contadores en Redis compartidos entre instancias. Si Redis no responde,
cada instancia cuenta en memoria hasta que vuelva. El ingreso, el registro
y la recuperación tienen un límite más estricto.

**Cuotas por plan** (`services/quota.service.js`). Lo que cuesta dinero
(generar voz, IA) tiene un límite diario según el plan; responde 403 con
`PREMIUM_REQUIRED` o 429 con `DAILY_LIMIT`.

**Baja de cuenta** (`services/accountCleanup.service.js`). Se borra el
usuario de verdad; todas las tablas que lo referencian borran en cascada.
Después se borran sus archivos en Cloudinary, su voz en ElevenLabs y los
audios en caché de sus publicaciones. Si un servicio externo falla, la
cuenta queda borrada igual y el fallo queda en el log.

**Roles.** `user`, `moderator` y `admin`; una migración los crea. Para
cambiar el rol de una cuenta: `npm run user:role -- <correo o usuario> admin`.

**Páginas legales y consentimientos** (`modules/legal`). Términos, privacidad,
normas de la comunidad y cómo borrar la cuenta, en `/legal/*`, escritos para
la ley chilena (19.496, 19.628 y 21.719) y las tiendas. El registro exige
`acceptTerms: true` y guarda qué versión se aceptó y cuándo; si
`TERMS_VERSION` cambia, la sesión trae `termsAccepted: false` y la app pide
aceptar la nueva (`POST /auth/accept-terms`). Clonar la voz, que es un dato
biométrico, exige `consent=true` y guarda la fecha; `DELETE /voice/profile`
la borra.

**Una ruta por función.** Cada endpoint de la API tiene su pantalla en la
app, y no hay rutas duplicadas: se quitaron `GET /feed` (es `GET /posts/feed`),
`GET /posts/nearby` (es `GET /layers/all/posts/nearby`), los "me gusta" de
comentarios bajo `/posts/comments`, `PATCH /notifications/:id/read` y
`POST /dreams/:id/contribute`. Las páginas web (`/legal`, verificar correo,
restablecer contraseña) y el webhook de RevenueCat no son pantallas de la app.

**Errores.** Todas las respuestas de error tienen `message` en español y un
`code` estable cuando la app tiene que reaccionar (por ejemplo, cuotas).
En producción no se envían trazas.

## App por capas

```text
lib/
  app/        tema, rutas (go_router con redirección por sesión)
  core/       configuración (--dart-define), red (sesión y sobre de
              respuestas), almacenamiento, bloqueo con huella, widgets comunes
  features/   una carpeta por función: data (fuentes y modelos),
              domain (entidades), presentation (pantallas y providers)
```

La configuración entra con `--dart-define` (`API_BASE_URL`, `SOCKET_URL`,
claves públicas de RevenueCat, datos de la tienda). No hay `.env` en la app.

## Pruebas y CI

- Backend: `npm run lint` y `npm test` (Jest con MySQL y Redis reales).
- App: `flutter analyze`, `flutter test` y un APK de prueba en CI.
- GitHub Actions corre las tres cosas en cada PR, más la imagen Docker.
