import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../config/app_theme.dart';

class OEEGauge extends StatelessWidget {
  final double oeeValue; // 0.0 to 1.0

  const OEEGauge({super.key, required this.oeeValue});

  @override
  Widget build(BuildContext context) {
    final percentage = (oeeValue * 100).toInt();
    final color = getOeeColor(oeeValue);

    return AspectRatio(
      aspectRatio: 1,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: 180,
              borderData: FlBorderData(show: false),
              sectionsSpace: 0,
              centerSpaceRadius: 100,
              sections: [
                // Filled Arc (OEE Value)
                PieChartSectionData(
                  color: color,
                  value: percentage.toDouble(),
                  radius: 12,
                  showTitle: false,
                ),
                // Remaining Arc (Grey)
                PieChartSectionData(
                  color: Colors.grey.shade300,
                  value: 100 - percentage.toDouble(),
                  radius: 12,
                  showTitle: false,
                ),
                // Bottom Half Placeholder (White/Transparent)
                PieChartSectionData(
                  color: Colors.transparent,
                  value: 100, // Takes up the remaining space visually
                  radius: 0,
                  showTitle: false,
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${percentage.toString()}%',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const Text(
                'Overall OEE',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
