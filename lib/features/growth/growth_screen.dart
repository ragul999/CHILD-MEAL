import 'package:flutter/material.dart';

import '../../data/models/child_profile.dart';
import '../../data/models/growth_record.dart';
import '../../data/repositories/growth_repository.dart';
import 'widgets/growth_chart.dart';
import 'widgets/growth_record_editor.dart';

class GrowthScreen extends StatefulWidget {
  const GrowthScreen({
    required this.profile,
    required this.repository,
    super.key,
  });

  final ChildProfile profile;
  final GrowthRepository repository;

  @override
  State<GrowthScreen> createState() => _GrowthScreenState();
}

class _GrowthScreenState extends State<GrowthScreen> {
  List<GrowthRecord> _records = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final records = await widget.repository.loadRecords(widget.profile.id);
      if (mounted) {
        setState(() {
          _records = records;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Growth records could not be loaded.';
          _loading = false;
        });
      }
    }
  }

  Future<void> _addRecord() async {
    final record = await showGrowthRecordEditor(context);
    if (record == null) {
      return;
    }
    try {
      final saved = await widget.repository.addRecord(
        childId: widget.profile.id,
        date: record.date,
        heightCm: record.heightCm,
        weightKg: record.weightKg,
      );
      setState(() => _records = [..._records, saved]);
    } catch (_) {
      setState(() => _error = 'The growth record could not be saved.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.profile.name}’s growth')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              children: [
                Text(
                  'Height & weight history',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Track measurements over time. This information is for '
                  'education and planning only, not medical diagnosis.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 18),
                if (_error != null)
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                if (_records.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Add a measurement to begin your child’s growth history.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else ...[
                  GrowthChart(records: _records, isHeight: true),
                  const SizedBox(height: 16),
                  GrowthChart(records: _records, isHeight: false),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Educational information',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Children grow at different rates. Regular, consistent '
                            'measurements can help families discuss nutrition and '
                            'development with a qualified healthcare professional.',
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'This app does not calculate percentiles or provide '
                            'medical diagnoses. Consult a pediatrician for concerns.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addRecord,
        icon: const Icon(Icons.add_chart),
        label: const Text('Add measurement'),
      ),
    );
  }
}
