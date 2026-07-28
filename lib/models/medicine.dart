class Medicine {
  final String name;

  final String dosage;

  final List<String> times;

  final List<int> notificationIds;

  Medicine({
    required this.name,
    required this.dosage,
    required this.times,
    required this.notificationIds,
  });

  Map<String, dynamic> toMap() {
    return {
      "name": name,

      "dosage": dosage,

      "times": times,

      "notificationIds": notificationIds,
    };
  }

  factory Medicine.fromMap(Map map) {
    List<String> medicineTimes = [];

    // 新版本
    if (map["times"] != null) {
      medicineTimes = List<String>.from(map["times"]);
    }
    // 兼容旧版本
    else if (map["time"] != null) {
      medicineTimes = [map["time"].toString()];
    }

    List<int> ids = [];

    // 新版本通知ID
    if (map["notificationIds"] != null) {
      ids = List<int>.from(map["notificationIds"]);
    }

    return Medicine(
      name: map["name"] ?? "",

      dosage: map["dosage"] ?? "",

      times: medicineTimes,

      notificationIds: ids,
    );
  }
}
