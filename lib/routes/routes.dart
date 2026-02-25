import 'package:flutter/material.dart';

import '../features/authentication/screens/intro_screen.dart';
import '../features/authentication/screens/phone_login_screen.dart';
import '../features/authentication/screens/otp_screen.dart';
import '../features/authentication/screens/pin_setup_screen.dart';
import '../features/authentication/screens/pin_verify_screen.dart';
import '../features/authentication/screens/profile_setup_screen.dart';

import '../features/authentication/screens/splash_screen.dart';
import '../features/chat/screens/chat_list_screen.dart';
import '../features/chat/screens/chat_screen.dart';

import 'app_routes.dart';

class AppPages {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case AppRoutes.intro:
        return MaterialPageRoute(
          builder: (_) => const IntroScreen(),
        );

      case AppRoutes.phoneLogin:
        return MaterialPageRoute(
          builder: (_) => const PhoneLoginScreen(),
        );

      case AppRoutes.otp:
        final verificationId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => OtpScreen(verificationId: verificationId),
        );

      case AppRoutes.pinSetup:
        return MaterialPageRoute(
          builder: (_) => const PinSetupScreen(),
        );

      case AppRoutes.pinVerify:
        return MaterialPageRoute(
          builder: (_) => const PinVerifyScreen(),
        );

      case AppRoutes.profileSetup:
        return MaterialPageRoute(
          builder: (_) => const ProfileSetupScreen(),
        );

      case AppRoutes.chatList:
        return MaterialPageRoute(
          builder: (_) => const ChatListScreen(),
        );

      case AppRoutes.chat:
        final userName = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(userName: userName),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const IntroScreen(),
        );
    }
  }
}