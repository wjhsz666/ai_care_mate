import 'dart:convert';
import 'package:http/http.dart' as http;

class AIHealthService {
  static const String apiKey = "your apikey";

  static const String apiUrl = "https://api.deepseek.com/chat/completions";

  static Future<String> analyzeHealth({
    required int total,

    required int taken,

    required int rate,

    required int days,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),

        headers: {
          "Content-Type": "application/json",

          "Authorization": "Bearer $apiKey",
        },

        body: jsonEncode({
          "model": "deepseek-chat",

          "messages": [
            {
              "role": "system",

              "content": """
你是一名专业健康管理助手。
根据用户提供的服药数据，
生成简短、积极、实用的健康建议。

要求：
1. 不进行疾病诊断
2. 不替代医生建议
3. 语言温和
4. 控制在150字以内
              """,
            },

            {
              "role": "user",

              "content":
                  """
用户健康数据：

本周计划服药次数：
$total 次

已完成：
$taken 次

完成率：
$rate%

连续坚持：
$days 天


请分析健康状态，并给出建议。
              """,
            },
          ],

          "temperature": 0.7,
        }),
      );

      print("状态码:");
      print(response.statusCode);

      print("返回:");
      print(response.body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final result = data["choices"][0]["message"]["content"];

        return result ?? "AI暂无建议";
      } else {
        return "AI分析失败，状态码:${response.statusCode}";
      }
    } catch (e) {
      return "AI服务暂时不可用，请稍后重试";
    }
  }
}
