import 'package:flutter/material.dart';
import 'package:ai_care_mate/services/medicine_service.dart';
import 'package:ai_care_mate/pages/add_medicine_page.dart';

class MedicinePage extends StatefulWidget {
  const MedicinePage({super.key});

  @override
  State<MedicinePage> createState() => _MedicinePageState();
}

class _MedicinePageState extends State<MedicinePage> {
  final MedicineService medicineService = MedicineService();

  @override
  Widget build(BuildContext context) {
    final medicines = medicineService.getMedicines();

    return Scaffold(
      appBar: AppBar(title: const Text("我的药物")),

      body: ListView.builder(
        itemCount: medicines.length,
        itemBuilder: (context, index) {
          final medicine = medicines[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.medication),
              title: Text(medicine["name"]),
              subtitle: Text("${medicine["time"]}\n${medicine["dosage"]}"),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddMedicinePage()),
          );

          setState(() {});
        },
      ),
    );
  }
}
