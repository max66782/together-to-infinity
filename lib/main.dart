import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';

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
      home: Scaffold(
        body: Center(
          child: Text(
            'Together, To Infinity ❤️',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}