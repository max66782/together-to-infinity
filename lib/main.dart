import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/splash/presentation/splash_screen.dart';

void main() {
  runApp(const TogetherToInfinityApp());
}

class TogetherToInfinityApp extends StatelessWidget {
  const TogetherToInfinityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Together, To Infinity',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}