/// Configuración de la app, fijada al compilar con `--dart-define`.
///
/// Ejemplo:
/// ```
/// flutter run \
///   --dart-define=API_BASE_URL=https://api.nexus.app/api/v1 \
///   --dart-define=SOCKET_URL=https://api.nexus.app
/// ```
///
/// Ninguna clave secreta va aquí: todo lo que se compila dentro de la app
/// se puede leer. Las claves de RevenueCat son públicas por diseño.
class AppConfig {
  const AppConfig._();

  /// URL base de la API (incluye `/api/v1`).
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000/api/v1',
  );

  /// URL del servidor de Socket.IO.
  static const String socketUrl = String.fromEnvironment(
    'SOCKET_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  /// Claves públicas del SDK de RevenueCat. Vacías: las compras quedan desactivadas.
  static const String revenueCatAndroidKey =
      String.fromEnvironment('REVENUECAT_ANDROID_KEY');
  static const String revenueCatIosKey =
      String.fromEnvironment('REVENUECAT_IOS_KEY');

  /// Huella del certificado de firma (Base64 del SHA-256) y Team ID de Apple,
  /// para que FreeRASP compruebe que la app no fue modificada.
  static const String signingCertHash =
      String.fromEnvironment('SIGNING_CERT_HASH');
  static const String appleTeamId = String.fromEnvironment('APPLE_TEAM_ID');

  /// Identificador de la app en las tiendas.
  static const String appId =
      String.fromEnvironment('APP_ID', defaultValue: 'com.nexus.app');

  /// Correo que recibe los avisos de seguridad de FreeRASP.
  static const String securityEmail =
      String.fromEnvironment('SECURITY_EMAIL', defaultValue: 'security@nexus.app');

  /// Dominio público (el APP_PUBLIC_URL del servidor). Los enlaces
  /// compartidos apuntan aquí; vacío, se comparte solo el texto.
  static const String publicUrl = String.fromEnvironment('PUBLIC_URL');

  static const String _termsUrl = String.fromEnvironment('TERMS_URL');
  static const String _privacyUrl = String.fromEnvironment('PRIVACY_URL');

  /// Páginas legales. Por defecto, las que publica el servidor en PUBLIC_URL;
  /// TERMS_URL y PRIVACY_URL las cambian por otras. Sin ninguna de las dos,
  /// quedan vacías y el registro las menciona sin enlace.
  static String get termsUrl => _termsUrl.isNotEmpty ? _termsUrl : _legal('terms');
  static String get privacyUrl => _privacyUrl.isNotEmpty ? _privacyUrl : _legal('privacy');

  /// Página pública para pedir el borrado de la cuenta (la pide Google Play).
  static String get deleteAccountUrl => _legal('delete-account');

  /// Normas de la comunidad (las piden las tiendas para apps con contenido de usuarios).
  static String get communityUrl => _legal('community');

  /// Edad mínima para usar Nexus; igual que LEGAL_MIN_AGE en el servidor.
  static const int minAge = int.fromEnvironment('MIN_AGE', defaultValue: 16);

  /// Correo de contacto y soporte que se muestra en Ajustes (SUPPORT_EMAIL).
  static const String supportEmail = String.fromEnvironment('SUPPORT_EMAIL');

  static String _legal(String page) {
    if (publicUrl.isEmpty) return '';
    final base = publicUrl.endsWith('/') ? publicUrl.substring(0, publicUrl.length - 1) : publicUrl;
    return '$base/legal/$page';
  }

  /// Timeouts de red.
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
