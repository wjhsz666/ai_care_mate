import 'package:hive/hive.dart';

class MedicineService {
  final Box box = Hive.box('medicines');

  void addMedicine(Map<String, dynamic> medicine) {
    box.add(medicine);
  }

  List<Map> getMedicines() {
    return box.values.cast<Map>().toList();
  }
}
