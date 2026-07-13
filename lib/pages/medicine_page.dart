import 'package:flutter/material.dart';
import '../models/medicine.dart';
import 'add_medicine_page.dart';

class MedicinePage extends StatelessWidget {
  MedicinePage({super.key});

  final List<Medicine> medicines = [
    Medicine(name: "降压药", dosage: "1片", time: "08:00"),
    Medicine(name: "阿托伐他汀", dosage: "1片", time: "20:00"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("我的药物")),
      body: ListView.builder(
        itemCount: medicines.length,
        itemBuilder: (context, index) {
          final medicine = medicines[index];

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              leading: const Icon(Icons.medication),
              title: Text(medicine.name),
              subtitle: Text("${medicine.time}\n${medicine.dosage}"),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(builder: (_) => const AddMedicinePage()),
          );
        },
      ),
    );
  }
}
