import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Status bar style — dark icons on the light background
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  ));
  runApp(const SmallWinsApp());
}

class SmallWinsApp extends StatelessWidget {
  const SmallWinsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Small Wins',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData(),
      home: const OnboardingScreen(),
    );
  }
}
