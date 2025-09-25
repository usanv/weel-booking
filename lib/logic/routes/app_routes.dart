import 'package:flutter/material.dart';
import 'package:weel_booking/pages/login_page/login_page.dart';
import 'package:weel_booking/pages/home_page/home_page.dart';
import 'package:weel_booking/pages/onboarding_page/onboarding_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String onboarding = '/';
  static const String loginPage = '/login-page';
  static const String mainPage = '/home-page';

  static final Map<String, WidgetBuilder> routes = {
    onboarding: (context) => const OnboardingPage(),
    loginPage: (context) => const LoginPage(),
    mainPage: (context) => const MainPage(),
  };
}
