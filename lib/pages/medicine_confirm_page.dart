import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/record_provider.dart';


class MedicineConfirmPage extends StatelessWidget {

  final String name;
  final String dosage;


  const MedicineConfirmPage({
    super.key,
    required this.name,
    required this.dosage,
  });


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("服药确认"),
      ),


      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,


          children: [

            const Text(
              "💊 服药提醒",
              style: TextStyle(
                fontSize:10,
                fontWeight:FontWeight.bold,
              ),
            ),


            const SizedBox(height:30),


            Text(
              name,
              style: const TextStyle(
                fontSize:10,
              ),
            ),


            const SizedBox(height:10),


            Text(
              "剂量: $dosage",
              style: const TextStyle(
                fontSize:10,
              ),
            ),


            const Spacer(),


            SizedBox(
              width:double.infinity,

              child: ElevatedButton(

                child:
                  const Text(
                    "已服用",
                    style:TextStyle(
                      fontSize:10,
                    ),
                  ),


                onPressed:(){

                  Provider.of<RecordProvider>(
                    context,
                    listen:false,

                  ).addRecord({

                    "name":name,

                    "dosage":dosage,

                    "taken":true,

                    "date":
                    DateTime.now().toString(),

                  });


                  Navigator.pop(context);


                },

              ),
            ),


            const SizedBox(height:20),

          ],
        ),
      ),
    );
  }
}