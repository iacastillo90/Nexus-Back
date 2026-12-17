import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router/app_router.dart';
import 'app/theme/nexus_theme.dart';
import 'core/services/freerasp_service.dart';
import 'core/services/push_notification_service.dart';
import 'core/storage/cache_service.dart';
import 'features/monetization/services/revenuecat_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FreeRaspService.initialize();

  final cache = await CacheService.open();

  // Firebase necesita los archivos de configuración del proyecto
  // (google-services.json y GoogleService-Info.plist). Sin ellos la app
  // sigue funcionando, sin notificaciones push ni reporte de errores.
  try {
    await Firebase.initializeApp();
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
    await PushNotificationService().initialize();
  } catch (e) {
    debugPrint('Firebase no está configurado: $e');
  }

  await RevenueCatService().init();

  runApp(
    ProviderScope(
      overrides: [cacheServiceProvider.overrideWithValue(cache)],
      child: const NexusApp(),
    ),
  );
}

class NexusApp extends ConsumerWidget {
  const NexusApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: 'Nexus',
      debugShowCheckedModeBanner: false,
      theme: NexusTheme.darkTheme,
      routerConfig: router,
    );
  }
}
