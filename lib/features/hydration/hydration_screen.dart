import 'package:flutter/material.dart';

import '../../data/models/water_record.dart';
import '../../data/repositories/water_repository.dart';

class HydrationScreen extends StatefulWidget {
  const HydrationScreen({required this.repository, super.key});

  final WaterRepository repository;

  @override
  State<HydrationScreen> createState() => _HydrationScreenState();
}

class _HydrationScreenState extends State<HydrationScreen> {
  List<WaterRecord> _records = [];
  int _targetMl = 1200;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final records = await widget.repository.loadRecords(DateTime.now());
      final target = await widget.repository.loadTarget();
      if (mounted) {
        setState(() {
          _records = records;
          _targetMl = target;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Hydration data could not be loaded.';
          _loading = false;
        });
      }
    }
  }

  Future<void> _addDrink(int amountMl) async {
    try {
      final record = await widget.repository.addRecord(
        date: DateTime.now(),
        amountMl: amountMl,
      );
      setState(() => _records = [..._records, record]);
    } catch (_) {
      setState(() => _error = 'The drink could not be saved.');
    }
  }

  Future<void> _deleteDrink(WaterRecord record) async {
    try {
      await widget.repository.deleteRecord(record.id);
      setState(
        () =>
            _records = _records.where((item) => item.id != record.id).toList(),
      );
    } catch (_) {
      setState(() => _error = 'The drink could not be deleted.');
    }
  }

  Future<void> _changeTarget() async {
    final controller = TextEditingController(text: _targetMl.toString());
    final target = await showDialog<int>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Daily hydration target'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(suffixText: 'ml'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text);
              Navigator.of(context).pop(value);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (target == null || target <= 0) {
      return;
    }
    try {
      await widget.repository.saveTarget(target);
      setState(() => _targetMl = target);
    } catch (_) {
      setState(() => _error = 'The hydration target could not be saved.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.repository.totalFor(_records);
    final progress = _targetMl == 0 ? 0.0 : (total / _targetMl).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Water intake'),
        actions: [
          IconButton(
            tooltip: 'Change hydration target',
            onPressed: _changeTarget,
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              children: [
                Text(
                  'Today’s hydration',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                Card(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.outlineVariant,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$total ml',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          'of $_targetMl ml target',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Text(
                  'Quick add',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [150, 250, 350, 500]
                      .map(
                        (amount) => FilledButton(
                          onPressed: () => _addDrink(amount),
                          child: Text('+ $amount ml'),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 20),
                Text(
                  'Drink records',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                if (_records.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'No drinks recorded today.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  ..._records.map(
                    (record) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(Icons.water_drop_outlined),
                        title: Text('${record.amountMl} ml'),
                        subtitle: Text(
                          '${record.date.hour.toString().padLeft(2, '0')}:'
                          '${record.date.minute.toString().padLeft(2, '0')}',
                        ),
                        trailing: IconButton(
                          tooltip: 'Delete drink',
                          onPressed: () => _deleteDrink(record),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
