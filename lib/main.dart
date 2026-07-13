import 'package:flutter/material.dart';
import 'pages/medicine_page.dart';

void main() {
  runApp(const AICareMateApp());
}

class AICareMateApp extends StatelessWidget {
  const AICareMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AICareMate',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: MedicinePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("❤️ AICareMate"), centerTitle: true),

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
                    "😊 早上好",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Text("今天是健康的一天"),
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
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 16),

                  Text("降压药"),

                  Text("08:00    1片"),

                  SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: null, child: Text("已服药")),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: Icon(Icons.schedule),
              title: Text("下一次提醒"),
              subtitle: Text("20:00 阿托伐他汀"),
            ),
          ),

          SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: Icon(Icons.smart_toy),
              title: Text("AI 健康助手"),
              subtitle: Text("有问题？点击咨询"),
            ),
          ),
        ],
      ),
    );
  }
}
