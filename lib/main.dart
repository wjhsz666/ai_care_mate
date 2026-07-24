import 'package:flutter/material.dart';
import 'pages/main_page.dart';
import 'theme/app_theme.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ai_care_mate/providers/medicine_provider.dart';
import 'package:provider/provider.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('medicines');

  await NotificationService.init();

  runApp(const AICareMateApp());
}

class AICareMateApp extends StatelessWidget {
  const AICareMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MedicineProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AICareMate',
        theme: AppTheme.lightTheme,
        home: const MainPage(),
      ),
    );
  }
}
