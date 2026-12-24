import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../data/models/growth_record.dart';

class GrowthChart extends StatelessWidget {
  const GrowthChart({required this.records, required this.isHeight, super.key});

  final List<GrowthRecord> records;
  final bool isHeight;

  @override
  Widget build(BuildContext context) {
    final values = records
        .map((record) => isHeight ? record.heightCm : record.weightKg)
        .toList();
    final minValue = values.reduce((a, b) => a < b ? a : b);
    final maxValue = values.reduce((a, b) => a > b ? a : b);
    final spread = (maxValue - minValue).clamp(1, double.infinity);
    final scheme = Theme.of(context).colorScheme;
    final color = isHeight ? scheme.primary : scheme.secondary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 18, 18, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isHeight ? 'Height history' : 'Weight history',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              isHeight ? 'Centimetres over time' : 'Kilograms over time',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  minY: minValue - spread * 0.2,
                  maxY: maxValue + spread * 0.2,
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: scheme.outlineVariant, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 42,
                        getTitlesWidget: (value, _) => Text(
                          value.toStringAsFixed(0),
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        interval: records.length > 5
                            ? (records.length - 1) / 4
                            : 1,
                        getTitlesWidget: (value, _) {
                          final index = value.round();
                          if (index < 0 || index >= records.length) {
                            return const SizedBox.shrink();
                          }
                          return Text(
                            DateFormat.Md().format(records[index].date),
                            style: Theme.of(context).textTheme.labelMedium,
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(
                        records.length,
                        (index) => FlSpot(index.toDouble(), values[index]),
                      ),
                      isCurved: true,
                      color: color,
                      barWidth: 4,
                      dotData: FlDotData(
                        getDotPainter: (_, _, _, _) => FlDotCirclePainter(
                          radius: 5,
                          color: color,
                          strokeWidth: 2,
                          strokeColor: scheme.surface,
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: color.withValues(alpha: 0.12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
