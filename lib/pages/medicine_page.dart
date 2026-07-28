import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/medicine_provider.dart';
import 'add_medicine_page.dart';
import 'edit_medicine_page.dart';
import 'package:ai_care_mate/providers/record_provider.dart';
import 'medicine_detail_page.dart';

class MedicinePage extends StatefulWidget {
  const MedicinePage({super.key});

  @override
  State<MedicinePage> createState() => _MedicinePageState();
}

class _MedicinePageState extends State<MedicinePage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<MedicineProvider>(context, listen: false).loadMedicines();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    final medicines = provider.medicines;

    return Scaffold(
      appBar: AppBar(title: const Text("我的药物")),

      body: medicines.isEmpty
          ? const Center(
              child: Text("暂无药物，请点击右下角 + 添加", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: medicines.length,
              itemBuilder: (context, index) {
                final medicine = medicines[index];
                print(medicine.runtimeType);

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          children: [
                            const Icon(Icons.medication),

                            const SizedBox(width: 12),

                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,

                                    MaterialPageRoute(
                                      builder: (_) => MedicineDetailPage(
                                        medicine: medicine,
                                      ),
                                    ),
                                  );
                                },

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(medicine.name),

                                    Text(
                                      "${medicine.times.join(", ")}\n${medicine.dosage}",
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),

                                  onPressed: () async {
                                    await Navigator.push(
                                      context,

                                      MaterialPageRoute(
                                        builder: (_) => EditMedicinePage(
                                          medicine: medicine,
                                          index: index,
                                        ),
                                      ),
                                    );

                                    // 编辑回来后刷新
                                    Provider.of<MedicineProvider>(
                                      context,
                                      listen: false,
                                    ).loadMedicines();
                                  },
                                ),

                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),

                                  onPressed: () async {
                                    await Provider.of<MedicineProvider>(
                                      context,
                                      listen: false,
                                    ).deleteMedicine(index);

                                    // 这里不要 Navigator.pop()
                                    // 否则会退出药物页面
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        SizedBox(
                          width: double.infinity,

                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.check),

                            label: const Text("已服用"),

                            onPressed: () {
                              Provider.of<RecordProvider>(
                                context,
                                listen: false,
                              ).addRecord({
                                "name": medicine.name,
                                "times": medicine.times,
                                "dosage": medicine.dosage,
                                "taken": true,
                                "date": DateTime.now().toString(),
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("已记录服药")),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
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

          // Provider 已自动刷新，无需 setState()
        },
      ),
    );
  }
}
