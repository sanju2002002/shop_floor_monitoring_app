// lib/presentation/widgets/common/kpi_card.dart (UPDATED)

import 'package:flutter/material.dart';
import '../../../config/app_theme.dart';
import 'package:intl/intl.dart';

class KPICard extends StatelessWidget {
  final String title;
  final double value; // 0.0 to 1.0
  final IconData icon;

  const KPICard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = NumberFormat.percentPattern().format(value);
    final color = getOeeColor(value);

    return Card(
      // Padding is 16.0, which is fine, but the content needs to be flexible
      child: Padding(
        padding: const EdgeInsets.all(
          8.0,
        ), // REDUCED PADDING SLIGHTLY FOR SAFETY
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min, // Keep row content compact
              children: [
                Icon(icon, color: color, size: 20), // SLIGHTLY SMALLER ICON
                const SizedBox(width: 4), // REDUCED SPACE
                Flexible(
                  // <<< FIX 1: Wrap title in Flexible
                  child: Text(
                    title,
                    // FIX 2: Reduced font size for titles
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall!.copyWith(fontSize: 14),
                    overflow: TextOverflow
                        .ellipsis, // Add ellipsis if it still overflows
                    maxLines: 1,
                  ),
                ),
              ],
            ),
            // The percentage text is big and looks okay in the image, but let's ensure it's contained:
            Flexible(
              child: Text(
                percentage,
                style: TextStyle(
                  fontSize: 28, // Reduced from 32
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: value,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6, // Reduced from 8
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ),
      ),
    );
  }
}
