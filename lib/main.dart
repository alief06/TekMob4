import 'package:flutter/material.dart';
import 'package:mindora/pages/splash_page.dart';
import 'package:mindora/utils/theme.dart';

void main() {
  runApp(const MindoraApp());
}

class MindoraApp extends StatelessWidget {
  const MindoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}
