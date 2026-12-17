import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../../core/config/app_config.dart';

class RevenueCatService {
  static final RevenueCatService _instance = RevenueCatService._internal();
  factory RevenueCatService() => _instance;
  RevenueCatService._internal();

  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;

    try {
      await Purchases.setLogLevel(kDebugMode ? LogLevel.debug : LogLevel.error);

      PurchasesConfiguration? configuration;

      final apiKey = Platform.isAndroid
          ? AppConfig.revenueCatAndroidKey
          : Platform.isIOS
              ? AppConfig.revenueCatIosKey
              : '';
      if (apiKey.isNotEmpty) {
        configuration = PurchasesConfiguration(apiKey);
      }

      if (configuration != null) {
        await Purchases.configure(configuration);
        _isInitialized = true;
        debugPrint('✅ RevenueCat initialized successfully');
      } else {
        debugPrint('⚠️ RevenueCat not initialized: API keys missing');
      }
    } catch (e) {
      debugPrint('❌ Error initializing RevenueCat: $e');
    }
  }

  /// Usa el id de Nexus como id de cliente en RevenueCat, para que el webhook
  /// del backend sepa a quién activar el plan.
  Future<void> logIn(String userId) async {
    if (!_isInitialized) return;
    try {
      await Purchases.logIn(userId);
    } catch (e) {
      debugPrint('RevenueCat logIn failed: $e');
    }
  }

  Future<void> logOut() async {
    if (!_isInitialized) return;
    try {
      if (!await Purchases.isAnonymous) await Purchases.logOut();
    } catch (e) {
      debugPrint('RevenueCat logOut failed: $e');
    }
  }

  Future<Offerings?> getOfferings() async {
    if (!_isInitialized) return null;
    try {
      return await Purchases.getOfferings();
    } catch (e) {
      debugPrint('❌ Error getting offerings: $e');
      return null;
    }
  }

  Future<CustomerInfo?> purchasePackage(Package package) async {
    if (!_isInitialized) return null;
    try {
      return (await Purchases.purchase(PurchaseParams.package(package))).customerInfo;
    } catch (e) {
      debugPrint('❌ Error purchasing package: $e');
      return null;
    }
  }

  Future<CustomerInfo?> restorePurchases() async {
    if (!_isInitialized) return null;
    try {
      return await Purchases.restorePurchases();
    } catch (e) {
      debugPrint('❌ Error restoring purchases: $e');
      return null;
    }
  }

  Future<bool> hasActiveEntitlement(String entitlementId) async {
    if (!_isInitialized) return false;
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (e) {
      debugPrint('❌ Error checking entitlement: $e');
      return false;
    }
  }
}
