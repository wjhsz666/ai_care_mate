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
  final TextEditingController timeController = TextEditingController();
  bool enableReminder = true;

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

            TextField(
              controller: timeController,
              decoration: const InputDecoration(
                labelText: "服药时间",
                border: OutlineInputBorder(),
              ),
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
                onPressed: () {
                  Provider.of<MedicineProvider>(
                    context,
                    listen: false,
                  ).addMedicine({
                    "name": nameController.text,

                    "dosage": dosageController.text,

                    "time": timeController.text,

                    "repeat": "每天",

                    "enabled": true,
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
