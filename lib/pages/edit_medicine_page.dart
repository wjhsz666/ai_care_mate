import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/medicine_provider.dart';

class EditMedicinePage extends StatefulWidget {
  final Map medicine;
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

    nameController = TextEditingController(text: widget.medicine["name"]);

    dosageController = TextEditingController(text: widget.medicine["dosage"]);

    timeController = TextEditingController(text: widget.medicine["time"]);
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

                onPressed: () {
                  Provider.of<MedicineProvider>(
                    context,
                    listen: false,
                  ).updateMedicine(widget.index, {
                    "name": nameController.text,

                    "dosage": dosageController.text,

                    "time": timeController.text,
                  });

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
