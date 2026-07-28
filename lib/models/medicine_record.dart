class MedicineRecord {

  final String name;

  final String time;

  final bool taken;


  MedicineRecord({
    required this.name,
    required this.time,
    required this.taken,
  });


  Map<String, dynamic> toMap() {

    return {
      "name": name,
      "time": time,
      "taken": taken,
      "date": DateTime.now()
          .toString(),
    };

  }


  factory MedicineRecord.fromMap(
      Map map) {

    return MedicineRecord(

      name: map["name"],

      time: map["time"],

      taken: map["taken"],

    );

  }

}