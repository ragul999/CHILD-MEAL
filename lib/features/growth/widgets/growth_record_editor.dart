import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_button.dart';
import '../../../data/models/growth_record.dart';

Future<GrowthRecord?> showGrowthRecordEditor(BuildContext context) {
  return showModalBottomSheet<GrowthRecord>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const GrowthRecordEditor(),
  );
}

class GrowthRecordEditor extends StatefulWidget {
  const GrowthRecordEditor({super.key});

  @override
  State<GrowthRecordEditor> createState() => _GrowthRecordEditorState();
}

class _GrowthRecordEditorState extends State<GrowthRecordEditor> {
  final _formKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: _date,
    );
    if (date != null) {
      setState(() => _date = date);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    Navigator.of(context).pop(
      GrowthRecord(
        id: 0,
        childId: 0,
        date: _date,
        heightCm: double.parse(_heightController.text),
        weightKg: double.parse(_weightController.text),
      ),
    );
  }

  String? _validateMeasurement(String? value) {
    final measurement = double.tryParse(value ?? '');
    if (measurement == null || measurement <= 0) {
      return 'Enter a valid measurement';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Add measurement',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_month_outlined),
                label: Text(DateFormat.yMMMMd().format(_date)),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _heightController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Height',
                  suffixText: 'cm',
                ),
                validator: _validateMeasurement,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _weightController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Weight',
                  suffixText: 'kg',
                ),
                validator: _validateMeasurement,
              ),
              const SizedBox(height: 20),
              AppButton(
                label: 'Save measurement',
                icon: Icons.save_outlined,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
