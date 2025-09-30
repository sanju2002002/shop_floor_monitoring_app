import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

// Mock data structure for chart
class DowntimeReason {
  final String reason;
  final double durationHours;
  final Color color;

  DowntimeReason(this.reason, this.durationHours, this.color);
}

class DowntimePieChart extends StatelessWidget {
  final List<DowntimeReason> data;

  const DowntimePieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // Calculate total duration to get percentages
    final totalDuration = data.fold(
      0.0,
      (sum, item) => sum + item.durationHours,
    );

    // Create FlChart sections
    List<PieChartSectionData> sections = data.map((item) {
      final percentage = (item.durationHours / totalDuration) * 100;
      return PieChartSectionData(
        color: item.color,
        value: percentage,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 80,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Downtime Breakdown (Last 7 Days)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 250,
              child: PieChart(
                PieChartData(
                  sections: sections,
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Legend
            Wrap(
              spacing: 8.0,
              children: data
                  .map(
                    (item) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(width: 10, height: 10, color: item.color),
                        const SizedBox(width: 4),
                        Text(item.reason, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
