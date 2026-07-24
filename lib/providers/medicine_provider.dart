import 'package:flutter/material.dart';
import '../services/medicine_service.dart';

class MedicineProvider extends ChangeNotifier {
  final MedicineService _service = MedicineService();

  List<Map> medicines = [];

  // 加载药物
  void loadMedicines() {
    medicines = _service.getMedicines();

    notifyListeners();
  }

  // 添加药物
  void addMedicine(Map<String, dynamic> medicine) {
    _service.addMedicine(medicine);

    loadMedicines();
  }

  // 修改药物
  void updateMedicine(int index, Map<String, dynamic> medicine) {
    _service.updateMedicine(index, medicine);

    loadMedicines();
  }

  // 删除药物
  void deleteMedicine(int index) {
    _service.deleteMedicine(index);

    loadMedicines();
  }
}
