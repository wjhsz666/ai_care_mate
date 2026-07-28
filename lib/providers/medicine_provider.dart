import 'package:flutter/material.dart';
import '../services/medicine_service.dart';
import 'package:ai_care_mate/models/medicine.dart';
import 'package:ai_care_mate/services/notification_service.dart';

import 'dart:convert';

import 'package:ai_care_mate/models/next_medicine.dart';

class MedicineProvider extends ChangeNotifier {
  final MedicineService _service = MedicineService();
  String? nextMedicineTime;

  List<Medicine> medicines = [];

  void loadMedicines() {
    final data = _service.getMedicines();

    medicines = data.map((e) => Medicine.fromMap(e)).toList();

    notifyListeners();
  }

  Future<void> addMedicine(Map<String, dynamic> medicine) async {
    print("进入 addMedicine");

    final notificationIds = <int>[];

    final times = List<String>.from(medicine["times"]);

    for (int i = 0; i < times.length; i++) {
      final id = DateTime.now().millisecondsSinceEpoch.remainder(100000) + i;

      notificationIds.add(id);

      await NotificationService.scheduleNotification(
        id: id,

        title: "💊 服药提醒",

        body: "${medicine["name"]} ${medicine["dosage"]}",

        payload: jsonEncode({
          "name": medicine["name"],
          "dosage": medicine["dosage"],
        }),

        scheduledTime: _parseTime(times[i]),
      );
    }

    // 保存通知ID
    medicine["notificationIds"] = notificationIds;

    _service.addMedicine(medicine);

    print("通知ID:");
    print(notificationIds);

    print("Hive保存完成");

    loadMedicines();
  }

  Future<void> updateMedicine(int index, Medicine medicine) async {
    // 1.取消旧提醒
    await NotificationService.cancelNotifications(medicine.notificationIds);

    final newIds = <int>[];

    // 2.创建新提醒
    for (int i = 0; i < medicine.times.length; i++) {
      final id = DateTime.now().millisecondsSinceEpoch.remainder(100000) + i;

      newIds.add(id);

      await NotificationService.scheduleNotification(
        id: id,

        title: "💊 服药提醒",

        body: "${medicine.name} ${medicine.dosage}",

        scheduledTime: _parseTime(medicine.times[i]),
      );
    }

    // 3.生成新的Medicine
    final updatedMedicine = Medicine(
      name: medicine.name,

      dosage: medicine.dosage,

      times: medicine.times,

      notificationIds: newIds,
    );

    // 4.保存
    _service.updateMedicine(index, updatedMedicine.toMap());

    loadMedicines();
  }

  Future<void> deleteMedicine(int index) async {
    final medicine = medicines[index];

    // 取消提醒
    await NotificationService.cancelNotifications(medicine.notificationIds);

    // 删除Hive数据
    _service.deleteMedicine(index);

    loadMedicines();
  }

  DateTime _parseTime(String time) {
    // 兼容中文冒号
    time = time.replaceAll("：", ":");

    final parts = time.split(":");

    final now = DateTime.now();

    var result = DateTime(
      now.year,
      now.month,
      now.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );

    if (result.isBefore(now)) {
      result = result.add(const Duration(days: 1));
    }

    return result;
  }

  NextMedicine? getNextMedicine() {

  if (medicines.isEmpty) {
    return null;
  }


  final now = DateTime.now();


  NextMedicine? result;


  DateTime? nearest;



  for (var medicine in medicines) {

    for (var medicineTime in medicine.times) {


      final cleanTime =
          medicineTime.trim().replaceAll("：", ":");


      final parts =
          cleanTime.split(":");


      if(parts.length != 2){
        continue;
      }


      final hour =
          int.tryParse(parts[0].trim());


      final minute =
          int.tryParse(parts[1].trim());


      if(hour == null || minute == null){
        continue;
      }



      DateTime target =
          DateTime(
            now.year,
            now.month,
            now.day,
            hour,
            minute,
          );



      if(target.isBefore(now)){

        target =
            target.add(
              const Duration(days:1),
            );

      }



      if(nearest == null || target.isBefore(nearest!)){


        nearest = target;


        result = NextMedicine(

          name: medicine.name,

          dosage: medicine.dosage,

          time: medicineTime,

        );

      }

    }

  }


  return result;

}

int getTodayPlanCount() {

  int count = 0;


  for (var medicine in medicines) {

    count += medicine.times.length;

  }


  return count;

}

int getTodayTakenCount(
    List records
) {

  final today =
      DateTime.now();


  return records.where((record){

    final date =
        DateTime.tryParse(
          record["date"] ?? "",
        );


    if(date == null){
      return false;
    }


    return date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;


  }).length;

}

double getTodayCompletionRate(
    List records
){

  final plan =
      getTodayPlanCount();


  if(plan == 0){
    return 0;
  }


  final taken =
      getTodayTakenCount(records);


  return taken / plan;

}

}
