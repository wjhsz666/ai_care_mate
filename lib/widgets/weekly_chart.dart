import 'package:flutter/material.dart';

class WeeklyChart extends StatelessWidget {
  final Map<String, int> data;

  const WeeklyChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final values = data.values.toList();

    final maxValue = values.isEmpty
        ? 1
        : values.reduce((a, b) => a > b ? a : b);

    return SizedBox(
      width: double.infinity,

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,

        mainAxisAlignment: MainAxisAlignment.spaceAround,

        children: data.entries.map((entry) {
          final value = entry.value;

          return Column(
            mainAxisAlignment: MainAxisAlignment.end,

            children: [
              Text("$value", style: const TextStyle(fontSize: 10)),

              const SizedBox(height: 4),

              Container(
                width: 18,

                height: maxValue == 0 ? 0 : 80 * value / maxValue,

                decoration: BoxDecoration(
                  color: Colors.blue,

                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              const SizedBox(height: 5),

              Text(entry.key, style: const TextStyle(fontSize: 9)),
            ],
          );
        }).toList(),
      ),
    );
  }
}
