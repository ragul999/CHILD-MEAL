import 'dart:typed_data';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../data/models/meal.dart';
import '../../data/models/weekly_report.dart';
import '../meal_plan/meal_plan_controller.dart';

class WeeklyReportScreen extends StatelessWidget {
  const WeeklyReportScreen({required this.controller, super.key});

  final MealPlanController controller;

  DateTime get _weekStart {
    final today = DateTime.now();
    final normalized = DateTime(today.year, today.month, today.day);
    return normalized.subtract(Duration(days: today.weekday - DateTime.monday));
  }

  WeeklyReport get _report {
    final end = _weekStart.add(const Duration(days: 7));
    return WeeklyReport(
      meals: controller.meals
          .where(
            (meal) =>
                !meal.date.isBefore(_weekStart) && meal.date.isBefore(end),
          )
          .toList(),
    );
  }

  Future<void> _exportPdf(BuildContext context) async {
    final bytes = await buildWeeklyReportPdf(_report);
    await Printing.layoutPdf(
      onLayout: (_) async => bytes,
      name: 'weekly-meal-report.pdf',
    );
  }

  @override
  Widget build(BuildContext context) {
    final report = _report;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly meal report'),
        actions: [
          IconButton(
            tooltip: 'Export PDF',
            onPressed: () => _exportPdf(context),
            icon: const Icon(Icons.picture_as_pdf_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
        children: [
          Text('This week', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  value: '${report.plannedMeals}',
                  label: 'Planned',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  value: '${report.completedMeals}',
                  label: 'Completed',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  value: '${report.uniqueIngredients}',
                  label: 'Ingredients',
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Meals by type',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 240,
                    child: BarChart(
                      BarChartData(
                        borderData: FlBorderData(show: false),
                        gridData: const FlGridData(show: false),
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          leftTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, _) {
                                final types = [
                                  MealType.breakfast,
                                  MealType.morningSnack,
                                  MealType.lunch,
                                  MealType.eveningSnack,
                                  MealType.dinner,
                                ];
                                final index = value.toInt();
                                if (index < 0 || index >= types.length) {
                                  return const SizedBox.shrink();
                                }
                                return Text(
                                  types[index].label,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.labelMedium,
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups:
                            [
                                  MealType.breakfast,
                                  MealType.morningSnack,
                                  MealType.lunch,
                                  MealType.eveningSnack,
                                  MealType.dinner,
                                ]
                                .asMap()
                                .entries
                                .map(
                                  (entry) => BarChartGroupData(
                                    x: entry.key,
                                    barRods: [
                                      BarChartRodData(
                                        toY: report
                                            .countFor(entry.value)
                                            .toDouble(),
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        width: 18,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ],
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _exportPdf(context),
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: const Text('Export PDF report'),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Text(value, style: Theme.of(context).textTheme.headlineSmall),
            Text(label, style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}

Future<Uint8List> buildWeeklyReportPdf(WeeklyReport report) async {
  final document = pw.Document();
  document.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (_) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Weekly Meal Report',
            style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          pw.Text('Planned meals: ${report.plannedMeals}'),
          pw.Text('Completed meals: ${report.completedMeals}'),
          pw.Text('Unique ingredients: ${report.uniqueIngredients}'),
          pw.SizedBox(height: 20),
          pw.Text(
            'Meals by type',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          ...[
            MealType.breakfast,
            MealType.morningSnack,
            MealType.lunch,
            MealType.eveningSnack,
            MealType.dinner,
          ].map((type) => pw.Text('${type.label}: ${report.countFor(type)}')),
        ],
      ),
    ),
  );
  return document.save();
}
