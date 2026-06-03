import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revinagriproject/controller/gridController.dart';
import 'package:fl_chart/fl_chart.dart';

class TelemetryChart extends StatelessWidget {
  const TelemetryChart({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GridProvider>();

    final history = provider.state.history;

    return Container(
      height: 220,
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Power Output (60 sec)",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: true),

                borderData: FlBorderData(show: false),

                titlesData: const FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: true),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),

                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    barWidth: 3,

                    dotData: const FlDotData(show: false),

                    spots: history.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), e.value);
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
