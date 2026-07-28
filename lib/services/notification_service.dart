import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'dart:convert';

import '../utils/navigator_key.dart';
import '../pages/medicine_confirm_page.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await _notifications.initialize(
      settings: settings,

      onDidReceiveNotificationResponse: (NotificationResponse response) {
        print("点击通知:");
        print(response.payload);

        if (response.payload != null) {
          final data = jsonDecode(response.payload!);

          navigatorKey.currentState?.push(
            MaterialPageRoute(
              builder: (_) => MedicineConfirmPage(
                name: data["name"],
                dosage: data["dosage"],
              ),
            ),
          );
        }
      },
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  static Future<void> showNotification({
    required int id,

    required String title,

    required String body,

    required DateTime scheduledTime,
  }) async {
    print("==========进入定时通知==========");

    print("id=$id");
    print("time=$scheduledTime");
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'medicine_channel',

          '服药提醒',

          channelDescription: '老人服药提醒通知',

          importance: Importance.high,

          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await _notifications.show(
      id: id,

      title: title,

      body: body,

      notificationDetails: details,
    );
  }

  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'medicine_channel',
          '服药提醒',
          channelDescription: '老人服药提醒通知',
          importance: Importance.high,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    print("当前时间:");
    print(DateTime.now());

    print("计划时间:");
    print(tz.TZDateTime.from(scheduledTime, tz.local));

    await _notifications.zonedSchedule(
      id: id,

      title: title,

      body: body,

      scheduledDate: tz.TZDateTime.from(scheduledTime, tz.local),

      notificationDetails: details,

      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,

      payload: payload,
    );
    final pending = await _notifications.pendingNotificationRequests();

    print("当前定时任务数量:${pending.length}");

    for (var item in pending) {
      print("通知ID:${item.id}");
      print("标题:${item.title}");
      print("内容:${item.body}");
    }
  }

  static Future<void> cancelNotifications(List<int> ids) async {
    for (final id in ids) {
      print("取消通知ID:$id");

      await _notifications.cancel(id: id);
    }
  }
}
