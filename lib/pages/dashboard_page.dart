import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/medicine_provider.dart';
import '../providers/record_provider.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final medicines = Provider.of<MedicineProvider>(context).medicines;

    final recordProvider = Provider.of<RecordProvider>(context);

    final taken = recordProvider.getTodayTakenCount();

    final total = medicines.length;

    return Scaffold(
      appBar: AppBar(title: const Text("今日健康")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "😊 今日状态",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.medication),

                title: const Text("今日药物"),

                trailing: Text(
                  "$total 种",
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),

                title: const Text("今日完成"),

                trailing: Text(
                  "$taken / $total",
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.timeline),

                title: const Text("完成率"),

                trailing: Text(
                  total == 0 ? "0%" : "${(taken / total * 100).round()}%",

                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
