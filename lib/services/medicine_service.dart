import 'package:hive/hive.dart';

class MedicineService {
  final Box box = Hive.box('medicines');

  void addMedicine(Map<String, dynamic> medicine) {
    box.add(medicine);
  }

  List<Map> getMedicines() {
    return box.values.cast<Map>().toList();
  }

  void updateMedicine(int index, Map<String, dynamic> medicine) {
    box.putAt(index, medicine);
  }

  void deleteMedicine(int index) {
    box.deleteAt(index);
  }
}
