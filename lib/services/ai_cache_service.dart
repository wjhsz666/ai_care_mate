import 'package:hive_flutter/hive_flutter.dart';

class AICacheService {
  static const String boxName = "ai_report_box";

  static Box? _box;

  static Future<Box> _getBox() async {
    if (_box != null && _box!.isOpen) {
      return _box!;
    }

    _box = await Hive.openBox(boxName);

    return _box!;
  }

  static Future<void> saveReport(String report) async {
    final box = await _getBox();

    await box.put("today_report", {
      "date": DateTime.now().toIso8601String(),

      "report": report,
    });

    print("AI缓存保存完成");
  }

  static Future<String?> getReport() async {
    final box = await _getBox();

    final data = box.get("today_report");

    if (data == null) {
      print("没有AI缓存");

      return null;
    }

    final savedDate = DateTime.parse(data["date"]);

    final now = DateTime.now();

    if (savedDate.year != now.year ||
        savedDate.month != now.month ||
        savedDate.day != now.day) {
      print("AI缓存过期");

      await clear();

      return null;
    }

    print("使用AI缓存");

    return data["report"];
  }

  static Future<void> clear() async {
    final box = await _getBox();

    await box.delete("today_report");

    print("AI缓存清除");
  }
}
