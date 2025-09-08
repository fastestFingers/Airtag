// ignore_for_file: deprecated_member_use

import 'package:airtag/consts/responsive_constants.dart';
import 'package:airtag/consts/theme_constants.dart';
import 'package:airtag/core/screens/navigation_screens/home_screen.dart';
import 'package:airtag/core/screens/navigation_screens/home_screen_subScreens/profile.dart';
import 'package:airtag/core/screens/navigation_screens/home_screen_subScreens/settings.dart';
import 'package:airtag/core/screens/navigation_screens/home_screen_subScreens/tagAlong.dart';
import 'package:airtag/core/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/home';
  static const String gooffAir = '/gooffAir';
  static const String tagNearby = '/tagNearby';
  static const String tagAlong = '/tagAlong';
  static const String tagFriend = '/tagFriend';
  static const String leaderboard = '/leaderboard';
  static const String settingScreen = '/settings';
  static const String profile = '/profile';

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  static Route<dynamic> generateRoute(RouteSettings settings) {
    try {
      _logger.i("Navigating to route: ${settings.name}");

      final screenWidth = MediaQueryData.fromWindow(
        WidgetsBinding.instance.window,
      ).size.width;

      final theme =
          screenWidth <= (ResponsiveSizes.smallPhone['width'] as double)
              ? AppTheme.smallPhoneTheme
              : AppTheme.bigPhoneTheme;

      Widget page;
      switch (settings.name) {
        case splash:
          page = SplashScreen();
          break;
        case home:
          page = HomeScreen();
          break;
        case gooffAir:
          page = const Scaffold(
            body: Center(child: Text('Gooff Air Screen')),
          );
          break;
        case tagNearby:
          page = const Scaffold(
            body: Center(child: Text('Tag Nearby Screen')),
          );
          break;
        case tagAlong:
          page = Tagalong();
          break;
        case profile:
          page = Profile();
          break;
        case tagFriend:
          page = const Scaffold(
            body: Center(child: Text('Tag Friend Screen')),
          );
          break;
        case leaderboard:
          page = const Scaffold(
            body: Center(child: Text('Leaderboard Screen')),
          );
          break;
        case settingScreen:
          page = Settings();
          break;
        default:
          _logger.w("Unknown route: ${settings.name}, redirecting to 404 page");
          page = const Scaffold(
            body: Center(
              child: Text(
                '404: Page Not Found',
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            ),
          );
      }

      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => Theme(data: theme, child: page),
        transitionDuration: const Duration(milliseconds: 500), 
        transitionsBuilder: (_, animation, __, child) {
          // Slide + Fade combo
          const begin = Offset(1.0, 0.0); // slide in from right
          const end = Offset.zero;
          final curve = Curves.easeInOut;

          final tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        settings: settings,
      );
    } catch (e, stackTrace) {
      _logger.e(
        "Error while generating route: ${settings.name}",
        error: e,
        stackTrace: stackTrace,
      );

      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(
            child: Text(
              'An unexpected error occurred while navigating.',
              style: TextStyle(fontSize: 16, color: Colors.redAccent),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        settings: settings,
      );
    }
  }
}