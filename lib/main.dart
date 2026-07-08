import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/splash/presentation/splash_screen.dart';
import 'services/audio_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AudioService.instance.load();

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