import 'package:flutter/material.dart';
import 'pages/main_page.dart';
import 'theme/app_theme.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:ai_care_mate/providers/medicine_provider.dart';
import 'package:provider/provider.dart';
import 'services/notification_service.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:ai_care_mate/providers/record_provider.dart';
import 'utils/navigator_key.dart';
import 'package:ai_care_mate/providers/health_ai_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('medicines');
  await Hive.openBox('records');

  tz.initializeTimeZones();

  tz.setLocalLocation(tz.getLocation('Asia/Shanghai'));

  await NotificationService.init();

  runApp(const AICareMateApp());
}

class AICareMateApp extends StatelessWidget {
  const AICareMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MedicineProvider()),

        ChangeNotifierProvider(create: (_) => RecordProvider()),

        ChangeNotifierProvider(
 create: (_) => HealthAIProvider(),
),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AICareMate',
        navigatorKey: navigatorKey,
        theme: AppTheme.lightTheme,
        home: const MainPage(),
      ),
    );
  }
}
