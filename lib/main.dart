import 'package:flutter/material.dart';
import 'pages/main_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AICareMateApp());
}

class AICareMateApp extends StatelessWidget {
  const AICareMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AICareMate',
      theme: AppTheme.lightTheme,
      home: const MainPage(),
    );
  }
}
