import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/medicine_provider.dart';
import 'add_medicine_page.dart';
import 'edit_medicine_page.dart';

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

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.medication),

                    title: Text(medicine["name"]),

                    subtitle: Text(
                      "${medicine["time"]}\n"
                      "${medicine["dosage"]}\n"
                      "${medicine["enabled"] == true ? "🔔提醒开启" : "未开启提醒"}",
                    ),

                    onTap: () async {
                      await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => EditMedicinePage(
                            medicine: medicine,

                            index: index,
                          ),
                        ),
                      );
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),

                      onPressed: () {
                        showDialog(
                          context: context,

                          builder: (context) {
                            return AlertDialog(
                              title: const Text("删除药物"),

                              content: Text("确定删除 ${medicine["name"]} 吗？"),

                              actions: [
                                TextButton(
                                  child: const Text("取消"),

                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),

                                TextButton(
                                  child: const Text("删除"),

                                  onPressed: () {
                                    Provider.of<MedicineProvider>(
                                      context,
                                      listen: false,
                                    ).deleteMedicine(index);

                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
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
