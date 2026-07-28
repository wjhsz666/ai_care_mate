import 'package:flutter/material.dart';

import '../services/record_service.dart';
import 'package:ai_care_mate/models/medicine.dart';

class RecordProvider extends ChangeNotifier {
  final RecordService _service = RecordService();

  List<Map> records = [];

  void addRecord(Map<String, dynamic> record) {
    print("========== 新增服药记录 ==========");
    print(record);

    _service.addRecord(record);

    print("========== Hive保存完成 ==========");

    loadRecords();
  }

  void loadRecords() {
    records = _service.getRecords();

    print("当前记录数量:");
    print(records.length);

    notifyListeners();
  }

  int getTodayTakenCount() {
    final today = DateTime.now();

    return records.where((record) {
      final date = DateTime.parse(record["date"]);

      return date.year == today.year &&
          date.month == today.month &&
          date.day == today.day &&
          record["taken"] == true;
    }).length;
  }

  int getTotalRecordCount() {
    return records.length;
  }

  Map<String, int> getWeeklyTakenCount() {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final result = {
      "周一": 0,
      "周二": 0,
      "周三": 0,
      "周四": 0,
      "周五": 0,
      "周六": 0,
      "周日": 0,
    };

    for (final record in records) {
      final date = DateTime.tryParse(record["date"] ?? "");

      if (date == null || record["taken"] != true) {
        continue;
      }

      final recordDay = DateTime(date.year, date.month, date.day);

      final diff = today.difference(recordDay).inDays;

      if (diff >= 0 && diff < 7) {
        switch (date.weekday) {
          case 1:
            result["周一"] = result["周一"]! + 1;
            break;

          case 2:
            result["周二"] = result["周二"]! + 1;
            break;

          case 3:
            result["周三"] = result["周三"]! + 1;
            break;

          case 4:
            result["周四"] = result["周四"]! + 1;
            break;

          case 5:
            result["周五"] = result["周五"]! + 1;
            break;

          case 6:
            result["周六"] = result["周六"]! + 1;
            break;

          case 7:
            result["周日"] = result["周日"]! + 1;
            break;
        }
      }
    }

    return result;
  }

  int getHealthScore(List<Medicine> medicines) {
    // 今日计划次数

    int total = 0;

    for (final medicine in medicines) {
      total += medicine.times.length;
    }

    if (total == 0) {
      return 0;
    }

    // 今日完成次数

    final taken = getTodayTakenCount();

    double score = taken / total * 80;

    // 连续服药天数奖励

    final days = getContinuousDays();

    score += days * 2;

    if (score > 100) {
      score = 100;
    }

    return score.round();
  }

  int getContinuousDays() {
    int days = 0;

    final now = DateTime.now();

    for (int i = 0; i < 30; i++) {
      final day = now.subtract(Duration(days: i));

      bool hasRecord = records.any((record) {
        final date = DateTime.tryParse(record["date"] ?? "");

        if (date == null) {
          return false;
        }

        return date.year == day.year &&
            date.month == day.month &&
            date.day == day.day;
      });

      if (hasRecord) {
        days++;
      } else {
        break;
      }
    }

    return days;
  }

  int getWeeklyTotalPlan(List<Medicine> medicines) {
    int total = 0;

    for (final medicine in medicines) {
      total += medicine.times.length;
    }

    return total * 7;
  }

  int getWeeklyTakenTotal() {
    int total = 0;

    final data = getWeeklyTakenCount();

    for (final value in data.values) {
      total += value;
    }

    return total;
  }
}
