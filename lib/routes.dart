// lib/routes.dart - Version complète
import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/loyalty/my_cards_screen.dart';
import 'screens/loyalty/loyalty_card_detail_screen.dart';
import 'screens/loyalty/stamp_progress_screen.dart';
import 'screens/scanner/qr_code_scanner_screen.dart';
import 'screens/scanner/points_validation_screen.dart';
import 'screens/account/account_settings_screen.dart';
import 'screens/account/personal_info_screen.dart';
import 'screens/account/notification_preferences_screen.dart';
import 'screens/merchant/merchant_dashboard_screen.dart';
import 'screens/merchant/customer_scan_screen.dart';
import 'screens/merchant/reward_creation_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String cardDetail = '/card-detail';
  static const String stampProgress = '/stamp-progress';
  static const String scanner = '/scanner';
  static const String pointsValidation = '/points-validation';
  static const String account = '/account';
  static const String personalInfo = '/personal-info';
  static const String notifications = '/notifications';
  static const String merchantDashboard = '/merchant-dashboard';
  static const String customerScan = '/customer-scan';
  static const String rewardCreation = '/reward-creation';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case forgotPassword:
        return MaterialPageRoute(
            builder: (_) => const ForgotPasswordScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const MyCardsScreen());
      case cardDetail:
        final cardId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => LoyaltyCardDetailScreen(cardId: cardId),
        );
      case stampProgress:
        final cardId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => StampProgressScreen(cardId: cardId),
        );
      case scanner:
        return MaterialPageRoute(
            builder: (_) => const QrCodeScannerScreen());
      case pointsValidation:
        return MaterialPageRoute(
            builder: (_) => const PointsValidationScreen());
      case account:
        return MaterialPageRoute(
            builder: (_) => const AccountSettingsScreen());
      case personalInfo:
        return MaterialPageRoute(
            builder: (_) => const PersonalInfoScreen());
      case notifications:
        return MaterialPageRoute(
            builder: (_) => const NotificationPreferencesScreen());
      case merchantDashboard:
        return MaterialPageRoute(
            builder: (_) => const MerchantDashboardScreen());
      case customerScan:
        return MaterialPageRoute(
            builder: (_) => const CustomerScanScreen());
      case rewardCreation:
        return MaterialPageRoute(
            builder: (_) => const RewardCreationScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Page ${settings.name} non trouvée'),
            ),
          ),
        );
    }
  }
}