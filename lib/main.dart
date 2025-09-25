import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weel_booking/app.dart';
import 'package:weel_booking/logic/providers/onboarding_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      child: const MyApp(),
    ),
  );
}
