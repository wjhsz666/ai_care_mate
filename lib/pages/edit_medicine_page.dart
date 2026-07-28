import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/medicine_provider.dart';

import 'package:ai_care_mate/models/medicine.dart';

class EditMedicinePage extends StatefulWidget {
  final Medicine medicine;

  final int index;

  const EditMedicinePage({
    super.key,
    required this.medicine,
    required this.index,
  });

  @override
  State<EditMedicinePage> createState() => _EditMedicinePageState();
}

class _EditMedicinePageState extends State<EditMedicinePage> {
  late TextEditingController nameController;
  late TextEditingController dosageController;
  late TextEditingController timeController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.medicine.name);

    dosageController = TextEditingController(text: widget.medicine.dosage);

    timeController = TextEditingController(
      text: widget.medicine.times.join(","),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("编辑药物")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "药物名称"),
            ),

            TextField(
              controller: dosageController,
              decoration: const InputDecoration(labelText: "剂量"),
            ),

            TextField(
              controller: timeController,
              decoration: const InputDecoration(labelText: "服药时间"),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                child: const Text("保存修改"),

                onPressed: () async {
                  await Provider.of<MedicineProvider>(
                    context,
                    listen: false,
                  ).updateMedicine(
                    widget.index,

                    Medicine(
                      name: nameController.text,

                      dosage: dosageController.text,

                      times: timeController.text
                          .split(",")
                          .map((e) => e.trim())
                          .toList(),

                      // 保留旧ID
                      // Provider内部会先取消，再生成新的
                      notificationIds: widget.medicine.notificationIds,
                    ),
                  );

                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
