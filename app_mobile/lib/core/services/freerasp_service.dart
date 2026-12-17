import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:freerasp/freerasp.dart';

import '../config/app_config.dart';

/// Protección en tiempo de ejecución (FreeRASP).
///
/// Solo cierra la app ante amenazas graves en la versión publicada: la app
/// modificada o con código inyectado. El resto (sin código de bloqueo, root,
/// emulador, tienda no oficial) se registra sin bloquear al usuario.
class FreeRaspService {
  const FreeRaspService._();

  static void initialize() {
    // Sin la huella del certificado de firma la comprobación de integridad
    // fallaría siempre, así que no se activa.
    if (AppConfig.signingCertHash.isEmpty) {
      debugPrint('FreeRASP desactivado: falta SIGNING_CERT_HASH');
      return;
    }

    try {
      final config = TalsecConfig(
        androidConfig: AndroidConfig(
          packageName: AppConfig.appId,
          certificateHashes: [AppConfig.signingCertHash],
        ),
        iosConfig: AppConfig.appleTeamId.isEmpty
            ? null
            : IOSConfig(appBundleIds: [AppConfig.appId], appTeamId: AppConfig.appleTeamId),
        watcherMail: AppConfig.securityEmail,
        isProd: kReleaseMode,
      );

      final callback = ThreatCallback(
        onAppIntegrity: () => _block('integridad de la app'),
        onHooks: () => _block('código inyectado'),
        onObfuscationIssues: () => _log('ofuscación'),
        onDebug: () => _log('depurador'),
        onDeviceBinding: () => _log('vínculo del dispositivo'),
        onDeviceID: () => _log('id de dispositivo'),
        onPasscode: () => _log('sin código de bloqueo'),
        onPrivilegedAccess: () => _log('root o jailbreak'),
        onSecureHardwareNotAvailable: () => _log('sin hardware seguro'),
        onSimulator: () => _log('emulador'),
        onUnofficialStore: () => _log('tienda no oficial'),
      );

      Talsec.instance.attachListener(callback);
      Talsec.instance.start(config);
    } catch (e) {
      debugPrint('FreeRASP no pudo iniciar: $e');
    }
  }

  static void _log(String threat) => debugPrint('[FreeRASP] $threat');

  static void _block(String threat) {
    _log(threat);
    if (kReleaseMode) exit(0);
  }
}
