# Poner Nexus en producción

Guía para un servidor Linux con Docker (Ubuntu 22.04 o 24.04, 2 CPU y 4 GB
de RAM como mínimo). La API, MySQL y Redis corren con `docker compose`;
Nginx recibe el tráfico con TLS y lo pasa a la API.

## 1. Dominio y servidor

1. Apunta el dominio (por ejemplo `nexus.tu-dominio.com`) a la IP del servidor
   con un registro A.
2. Instala Docker, Nginx y Certbot:

   ```bash
   curl -fsSL https://get.docker.com | sh
   sudo apt install -y nginx certbot
   ```

3. Abre solo los puertos 22, 80 y 443 en el firewall. MySQL, Redis y la API
   no se publican hacia afuera.

## 2. Código y variables

```bash
sudo git clone https://github.com/iacastillo90/nexus-back /opt/nexus
cd /opt/nexus
cp .env.example .env            # claves de MySQL para docker compose
cp back/.env.example back/.env  # configuración de la API
chmod 600 .env back/.env
```

Completa `back/.env`. En producción la API no arranca sin `APP_PUBLIC_URL`,
`MAIL_FROM`, `CONTENT_DNA_SECRET` y un `JWT_SECRET` de 32 caracteres o más.
Las demás activan cada función:

| Variable | Valor |
|---|---|
| `NODE_ENV` | `production` |
| `APP_PUBLIC_URL` | `https://nexus.tu-dominio.com` |
| `TRUST_PROXY` | `1` (la API está detrás de Nginx) |
| `JWT_SECRET`, `CONTENT_DNA_SECRET` | `openssl rand -hex 32` cada uno |
| `SMTP_*`, `MAIL_FROM` | Datos de tu proveedor de correo |
| `CLOUDINARY_*` | Para fotos y audio |
| `OPENAI_API_KEY` o `GEMINI_API_KEY` | Según `AI_PROVIDER` |
| `ELEVENLABS_API_KEY` | Solo si usas la voz clonada |
| `REVENUECAT_WEBHOOK_AUTH` | El secreto del webhook en RevenueCat |
| `ANDROID_CERT_SHA256`, `APPLE_TEAM_ID` | Para que los enlaces abran la app |
| `ANDROID_STORE_URL`, `IOS_STORE_URL` | Botones de descarga en los enlaces |

## 3. Levantar la API

```bash
docker compose up -d --build
docker compose ps                         # nexus-api debe quedar "healthy"
curl -s http://127.0.0.1:3000/api/v1/health
```

Las migraciones corren solas antes de que arranque la API.

## 4. Nginx y TLS

```bash
sudo mkdir -p /var/www/certbot
sudo cp deploy/nginx/nexus.conf /etc/nginx/sites-available/nexus.conf
sudo sed -i 's/nexus.example.com/nexus.tu-dominio.com/g' /etc/nginx/sites-available/nexus.conf
```

La primera vez el certificado no existe, así que primero se pide con el
bloque del puerto 80 solo:

```bash
sudo certbot certonly --webroot -w /var/www/certbot -d nexus.tu-dominio.com
sudo ln -s /etc/nginx/sites-available/nexus.conf /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx
```

Certbot renueva el certificado solo. Comprueba con
`sudo certbot renew --dry-run`.

## 5. Copias de seguridad

```bash
sudo crontab -e
# 30 3 * * * cd /opt/nexus && ./deploy/backup.sh >> /var/log/nexus-backup.log 2>&1
```

Guarda 14 días en `/var/backups/nexus`. Copia esa carpeta fuera del servidor
(otro servidor o almacenamiento en la nube). Para restaurar:

```bash
gunzip -c /var/backups/nexus/nexus-AAAAMMDD-HHMMSS.sql.gz \
  | docker compose exec -T -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" nexus-db mysql -uroot "$DB_NAME"
```

Prueba una restauración en otro equipo antes del lanzamiento.

## 6. Monitoreo

- `https://nexus.tu-dominio.com/api/v1/health` responde 200 si la base de
  datos y Redis funcionan, y 503 si no. Configúralo en un servicio de
  monitoreo (UptimeRobot, Better Stack u otro) para que te avise.
- Registros: `docker compose logs -f nexus-api`. Docker rota los archivos
  (5 de 20 MB).
- Errores de la app: Firebase Crashlytics, cuando la app tenga los archivos de
  Firebase.

## 6b. Moderadores

Crea tu cuenta desde la app y dale el rol de admin (o `moderator` a quien
revise reportes):

```bash
docker compose run --rm nexus-api npm run user:role -- tu-correo@dominio.com admin
```

Al volver a entrar, la app muestra Ajustes > Moderación.

## 7. Actualizar

```bash
cd /opt/nexus
./deploy/backup.sh
git pull
docker compose up -d --build
```

## 8. La app

Ver `app_mobile/README.md`. Para producción compila con
`--dart-define-from-file=prod.json`, donde `prod.json` tiene al menos:

```json
{
  "API_BASE_URL": "https://nexus.tu-dominio.com/api/v1",
  "SOCKET_URL": "https://nexus.tu-dominio.com",
  "PUBLIC_URL": "https://nexus.tu-dominio.com"
}
```

Con `PUBLIC_URL`, la app enlaza a las páginas legales del propio servidor:
`/legal/terms`, `/legal/privacy`, `/legal/community` y
`/legal/delete-account` (esta última es la que pide Google Play para el
borrado de cuentas). `TERMS_URL` y `PRIVACY_URL` solo hacen falta si los
textos viven en otro sitio. Agrega también `"SUPPORT_EMAIL"` (contacto que
la app muestra en Ajustes, lo piden las tiendas) y, si cambias la edad
mínima, `"MIN_AGE"` igual a `LEGAL_MIN_AGE`.

En el `.env` del servidor completa `LEGAL_NAME` (razón social),
`LEGAL_TAX_ID` (RUT), `LEGAL_ADDRESS` (domicilio) y `SUPPORT_EMAIL`. Mientras
falten, las páginas muestran "[… por completar]". Cuando estén completas y
revisadas, pon `LEGAL_REVIEWED=true`.

Si cambias un texto legal de forma relevante, sube `TERMS_VERSION` en
`back/src/modules/legal/legal.version.js`: la app le pide a cada persona
aceptar la versión nueva antes de seguir.

El ícono es provisional (`app_mobile/assets/images`). Para cambiarlo,
reemplaza `app_icon.png` (1024 × 1024), `app_icon_foreground.png` y
`splash_logo.png` y corre `dart run flutter_launcher_icons` y
`dart run flutter_native_splash:create` dentro de `app_mobile`.

Y en `app_mobile/android/gradle.properties` cambia
`nexus.deepLinkHost` por tu dominio.
