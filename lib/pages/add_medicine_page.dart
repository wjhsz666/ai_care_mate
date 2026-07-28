import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ai_care_mate/providers/medicine_provider.dart';

class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dosageController = TextEditingController();
  List<String> times = [];
  bool enableReminder = true;

  Future<void> pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final time =
          "${picked.hour.toString().padLeft(2, '0')}:"
          "${picked.minute.toString().padLeft(2, '0')}";

      setState(() {
        times.add(time);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("新增药物")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "药物名称",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: dosageController,
              decoration: const InputDecoration(
                labelText: "剂量",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text("服药时间", style: TextStyle(fontSize: 18)),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,

                  children: times.map((time) {
                    return Chip(
                      label: Text(time),

                      deleteIcon: const Icon(Icons.close),

                      onDeleted: () {
                        setState(() {
                          times.remove(time);
                        });
                      },
                    );
                  }).toList(),
                ),

                TextButton.icon(
                  icon: const Icon(Icons.add),

                  label: const Text("添加时间"),

                  onPressed: pickTime,
                ),
              ],
            ),

            SwitchListTile(
              title: const Text("开启服药提醒"),

              value: enableReminder,

              onChanged: (value) {
                setState(() {
                  enableReminder = value;
                });
              },
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () async {
                  if (times.isEmpty) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text("请选择服药时间")));

                    return;
                  }
                  await Provider.of<MedicineProvider>(
                    context,
                    listen: false,
                  ).addMedicine({
                    "name": nameController.text,

                    "dosage": dosageController.text,

                    "times": times,
                  });

                  Navigator.pop(context);
                },

                child: const Text("保存"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
