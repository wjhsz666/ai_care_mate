import 'package:hive/hive.dart';


class RecordService {

  final Box box =
      Hive.box('records');


  void addRecord(
      Map<String,dynamic> record) {

    box.add(record);

  }


  List<Map> getRecords(){

    return box.values
        .cast<Map>()
        .toList();

  }


}