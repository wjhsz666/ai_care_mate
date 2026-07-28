import 'package:flutter/material.dart';
import '../models/health_report.dart';

class HealthAIProvider extends ChangeNotifier {


  String generateAdvice({
    required int score,
    required int taken,
    required int total,
    required int days,
  }) {


    if(total == 0){
      return "暂无服药数据，开始记录后 AI 会分析你的健康情况。";
    }


    final rate =
        (taken / total * 100).round();



    if(score >= 90){

      return
      "过去一段时间你的服药规律很好，"
      "完成率 $rate%，已经连续坚持 $days 天。"
      "建议继续保持当前习惯。";

    }


    if(score >= 70){

      return
      "你的健康管理情况良好，"
      "完成率 $rate%。"
      "建议减少漏服，保持规律。";

    }


    return
    "近期服药完成率 $rate%，"
    "建议检查提醒时间是否合适，"
    "避免漏服。";

  }

  HealthReport generateWeeklyReport({
  required int total,
  required int taken,
  required int days,
}) {


  int rate = total == 0
      ? 0
      : (taken / total * 100).round();



  String summary;


  if(rate >= 90){

    summary =
    "本周服药依从性优秀，"
    "保持规律习惯。";

  }

  else if(rate >=70){

    summary =
    "本周健康管理良好，"
    "建议减少漏服。";

  }

  else {

    summary =
    "本周存在较多漏服，"
    "建议调整提醒时间。";

  }



  return HealthReport(

    total: total,

    taken: taken,

    rate: rate,

    days: days,

    summary: summary,

  );

}


}