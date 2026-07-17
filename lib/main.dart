import 'package:flutter/material.dart';
import 'pages/main_page.dart';
import 'theme/app_theme.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('medicines');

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
