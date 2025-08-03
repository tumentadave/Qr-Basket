import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';
import '../presentation/save_qr_code_screen/save_qr_code_screen.dart';
import '../presentation/qr_code_detail_screen/qr_code_detail_screen.dart';
import '../presentation/qr_scanner_screen/qr_scanner_screen.dart';
import '../presentation/qr_wallet_home_screen/qr_wallet_home_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String settings = '/settings-screen';
  static const String saveQrCode = '/save-qr-code-screen';
  static const String qrCodeDetail = '/qr-code-detail-screen';
  static const String qrScanner = '/qr-scanner-screen';
  static const String qrWalletHome = '/qr-wallet-home-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    settings: (context) => const SettingsScreen(),
    saveQrCode: (context) => const SaveQrCodeScreen(),
    qrCodeDetail: (context) => const QrCodeDetailScreen(),
    qrScanner: (context) => const QrScannerScreen(),
    qrWalletHome: (context) => const QrWalletHomeScreen(),
    // TODO: Add your other routes here
  };
}
