import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/record_provider.dart';


class RecordPage extends StatefulWidget {

  const RecordPage({super.key});


  @override
  State<RecordPage> createState() => _RecordPageState();

}


class _RecordPageState extends State<RecordPage> {


  @override
  void initState() {

    super.initState();


    Future.microtask(() {

      Provider.of<RecordProvider>(
        context,
        listen:false,
      ).loadRecords();

    });

  }



  @override
  Widget build(BuildContext context) {


    final records =
        Provider.of<RecordProvider>(context)
        .records;



    return Scaffold(

      appBar: AppBar(
        title: const Text("服药历史"),
      ),



      body: records.isEmpty

      ?

      const Center(
        child: Text(
          "暂无服药记录",
          style: TextStyle(
            fontSize:18,
          ),
        ),
      )


      :

      ListView.builder(

        padding:
          const EdgeInsets.all(12),


        itemCount:
          records.length,


        itemBuilder:(context,index){


          final record =
              records[index];



          return Card(

            child: ListTile(

              leading:
                const Icon(
                  Icons.check_circle,
                  color:Colors.green,
                ),


              title:
                Text(
                  record["name"] ?? "",
                  style: const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),



              subtitle:
                Text(

                  "剂量: ${record["dosage"] ?? ""}\n"
                  "${record["date"] ?? ""}",

                ),


            ),

          );


        },

      ),

    );

  }

}