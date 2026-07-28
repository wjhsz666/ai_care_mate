import 'package:flutter/material.dart';

import '../models/medicine.dart';
import '../providers/record_provider.dart';
import 'package:provider/provider.dart';

class MedicineDetailPage extends StatelessWidget {
  final Medicine medicine;

  const MedicineDetailPage({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    final records = Provider.of<RecordProvider>(context).records;

    // 当前药物记录
    final medicineRecords = records.where((record) {
      return record["name"] == medicine.name;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(medicine.name)),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      "💊 ${medicine.name}",
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      "剂量：${medicine.dosage}",
                      style: const TextStyle(fontSize: 10),
                    ),

                    const SizedBox(height: 10),

                    Text("服药时间：", style: const TextStyle(fontSize: 10)),

                    ...medicine.times.map(
                      (time) => Text(
                        "  ⏰ $time",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "📊 服药统计",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      "累计服用：${medicineRecords.length} 次",
                      style: const TextStyle(fontSize: 10),
                    ),

                    const SizedBox(height: 10),

                    if (medicineRecords.isNotEmpty)
                      Text(
                        "最近一次："
                        "${medicineRecords.last["date"]}",
                      )
                    else
                      const Text("最近一次：暂无"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
