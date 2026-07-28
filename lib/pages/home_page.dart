import 'package:flutter/material.dart';
import 'package:ai_care_mate/providers/medicine_provider.dart';
import 'package:ai_care_mate/providers/record_provider.dart';
import 'package:provider/provider.dart';
import 'record_page.dart';
import '../widgets/weekly_chart.dart';
import 'package:ai_care_mate/providers/health_ai_provider.dart';
import 'package:ai_care_mate/services/ai_health_service.dart';
import 'package:ai_care_mate/services/ai_cache_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String aiReport = "正在分析...";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      loadAIReport();
    });
  }

  Future<void> loadAIReport() async {
    print("========== 开始AI分析 ==========");

    aiReport = "AI正在分析...";

    final medicineProvider = Provider.of<MedicineProvider>(
      context,
      listen: false,
    );

    final recordProvider = Provider.of<RecordProvider>(context, listen: false);

    final medicines = medicineProvider.medicines;

    int total = 0;

    for (final medicine in medicines) {
      total += medicine.times.length;
    }

    final taken = recordProvider.getTodayTakenCount();

    print("开始读取AI缓存");

    final cache = await AICacheService.getReport();

    print("缓存结果:");
    print(cache);

    if (cache != null) {
      setState(() {
        aiReport = cache;
      });

      return;
    }

    print("准备调用DeepSeek");

    final result = await AIHealthService.analyzeHealth(
      total: total,

      taken: taken,

      rate: total == 0 ? 0 : (taken / total * 100).round(),

      days: recordProvider.getContinuousDays(),
    );

    print("DeepSeek调用结束");

    await AICacheService.saveReport(result);

    setState(() {
      aiReport = result;
    });

    print("========== AI更新完成 ==========");
  }

  Widget build(BuildContext context) {
    print("========== HomePage build ==========");
    final medicineProvider = Provider.of<MedicineProvider>(context);

    final medicines = medicineProvider.medicines;

    final recordProvider = Provider.of<RecordProvider>(context);

    final score = recordProvider.getHealthScore(medicines);

    final taken = recordProvider.getTodayTakenCount();

    final aiProvider = Provider.of<HealthAIProvider>(context);

    int total = 0;

    for (var medicine in medicines) {
      total += medicine.times.length;
    }

    final nextMedicine = Provider.of<MedicineProvider>(
      context,
    ).getNextMedicine();

    final weeklyTotal = recordProvider.getWeeklyTotalPlan(medicines);

    final weeklyTaken = recordProvider.getWeeklyTakenTotal();

    final report = aiProvider.generateWeeklyReport(
      total: weeklyTotal,

      taken: weeklyTaken,

      days: recordProvider.getContinuousDays(),
    );

    return Scaffold(
      appBar: AppBar(title: const Text("❤️ 智能药箱"), centerTitle: true),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "😊 您好",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Text("今天是健康的一天", style: TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 85,
                    height: 85,

                    child: Stack(
                      alignment: Alignment.center,

                      children: [
                        SizedBox(
                          width: 85,
                          height: 85,

                          child: CircularProgressIndicator(
                            value: score / 100,

                            strokeWidth: 10,

                            backgroundColor: Colors.grey.shade200,
                          ),
                        ),

                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Text(
                              "$score",
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const Text("健康分", style: TextStyle(fontSize: 10)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 25),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "❤️ 今日健康状态",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          score >= 90
                              ? "优秀 👍"
                              : score >= 70
                              ? "良好 🙂"
                              : "需要关注 ⚠️",
                          style: const TextStyle(fontSize: 10),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "连续服药 ${recordProvider.getContinuousDays()} 天",
                          style: TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      const Text(
                        "🤖 AI健康助手",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      IconButton(
                        icon: const Icon(Icons.refresh),

                        onPressed: () async {
                          await AICacheService.clear();

                          await loadAIReport();
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    aiReport,
                    style: const TextStyle(fontSize: 10, height: 1.5),
                  ),
                ],
              ),
            ),
          ),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "📊 本周健康报告",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "服药完成率 ${report.rate}%",
                    style: const TextStyle(fontSize: 10),
                  ),

                  const SizedBox(height: 10),

                  LinearProgressIndicator(
                    value: report.rate / 100,
                    minHeight: 10,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "本周计划：${report.total} 次",
                    style: TextStyle(fontSize: 10),
                  ),

                  Text("已完成：${report.taken} 次", style: TextStyle(fontSize: 10)),

                  Text("连续坚持：${report.days} 天", style: TextStyle(fontSize: 10)),
                  const SizedBox(height: 15),

                  Text(report.summary, style: const TextStyle(fontSize: 10)),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "💊 今日服药",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 16),

                  Text(
                    total == 0 ? "暂无服药计划" : "今日需要服用 $total 次",
                    style: TextStyle(fontSize: 10),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "已完成: $taken / $total 次",
                    style: TextStyle(fontSize: 10),
                  ),

                  const SizedBox(height: 12),

                  LinearProgressIndicator(
                    value: total == 0 ? 0 : taken / total,

                    minHeight: 12,

                    borderRadius: BorderRadius.circular(10),

                    backgroundColor: Colors.grey.shade300,

                    color: taken == total && total > 0
                        ? Colors.green
                        : Colors.blue,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    total == 0
                        ? "完成率 0%"
                        : "完成率 ${(taken / total * 100).round()}%",
                    style: TextStyle(fontSize: 10),
                  ),

                  SizedBox(height: 20),

                  const SizedBox(
                    width: double.infinity,
                    child: Text("提醒正常运行中", style: TextStyle(fontSize: 10)),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: Icon(Icons.schedule),
              title: Text("下一次提醒", style: TextStyle(fontSize: 10)),
              subtitle: Text(
                nextMedicine == null
                    ? "暂无提醒"
                    : "${nextMedicine.time} ${nextMedicine.name}",
                style: TextStyle(fontSize: 10),
              ),
            ),
          ),
          SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: const Icon(Icons.history),

              title: const Text("服药历史", style: TextStyle(fontSize: 10)),

              onTap: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(builder: (_) => const RecordPage()),
                );
              },
            ),
          ),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "📊 最近7天服药趋势",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  SizedBox(
                    height: 130,
                    width: double.infinity,
                    child: WeeklyChart(
                      data: recordProvider.getWeeklyTakenCount(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 8),
        ],
      ),
    );
  }
}
