import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/widgets/app_button.dart';
import '../../data/models/food_diary_entry.dart';
import '../../data/models/meal.dart';
import '../../data/repositories/food_diary_repository.dart';

class FoodDiaryScreen extends StatefulWidget {
  const FoodDiaryScreen({required this.repository, super.key});

  final FoodDiaryRepository repository;

  @override
  State<FoodDiaryScreen> createState() => _FoodDiaryScreenState();
}

class _FoodDiaryScreenState extends State<FoodDiaryScreen> {
  List<FoodDiaryEntry> _entries = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final entries = await widget.repository.loadEntries();
      if (mounted) {
        setState(() {
          _entries = entries;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Food diary entries could not be loaded.';
          _loading = false;
        });
      }
    }
  }

  Future<void> _showEditor([FoodDiaryEntry? entry]) async {
    final saved = await showModalBottomSheet<FoodDiaryEntry>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _FoodDiaryEditor(entry: entry),
    );
    if (saved == null) {
      return;
    }
    try {
      if (entry == null) {
        final created = await widget.repository.addEntry(saved);
        setState(() => _entries = [created, ..._entries]);
      } else {
        await widget.repository.updateEntry(saved);
        setState(
          () => _entries = _entries
              .map((item) => item.id == saved.id ? saved : item)
              .toList(),
        );
      }
    } catch (_) {
      setState(() => _error = 'The food diary entry could not be saved.');
    }
  }

  Future<void> _deleteEntry(FoodDiaryEntry entry) async {
    try {
      await widget.repository.deleteEntry(entry.id);
      setState(
        () => _entries = _entries.where((item) => item.id != entry.id).toList(),
      );
    } catch (_) {
      setState(() => _error = 'The food diary entry could not be deleted.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Food diary')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              children: [
                Text(
                  'Actually consumed',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'Record meals, quantities, meal times and notes.',
                  style: Theme.of(context).textTheme.bodyLarge,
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
                if (_entries.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Add your first consumed meal.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  ..._entries.map(
                    (entry) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(entry.mealType.icon)),
                        title: Text(entry.title),
                        subtitle: Text(
                          '${entry.mealType.label} • ${entry.quantity}\n'
                          '${DateFormat.yMMMd().add_jm().format(entry.consumedAt)}'
                          '${entry.notes.isEmpty ? '' : '\n${entry.notes}'}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Edit entry',
                              onPressed: () => _showEditor(entry),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              tooltip: 'Delete entry',
                              onPressed: () => _deleteEntry(entry),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showEditor(),
        icon: const Icon(Icons.add),
        label: const Text('Add consumed meal'),
      ),
    );
  }
}

class _FoodDiaryEditor extends StatefulWidget {
  const _FoodDiaryEditor({this.entry});

  final FoodDiaryEntry? entry;

  @override
  State<_FoodDiaryEditor> createState() => _FoodDiaryEditorState();
}

class _FoodDiaryEditorState extends State<_FoodDiaryEditor> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();
  late MealType _mealType;
  late DateTime _consumedAt;

  @override
  void initState() {
    super.initState();
    _mealType = widget.entry?.mealType ?? MealType.breakfast;
    _consumedAt = widget.entry?.consumedAt ?? DateTime.now();
    _titleController.text = widget.entry?.title ?? '';
    _quantityController.text = widget.entry?.quantity ?? '';
    _notesController.text = widget.entry?.notes ?? '';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
      initialDate: _consumedAt,
    );
    if (date == null || !mounted) {
      return;
    }
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_consumedAt),
    );
    if (time == null) {
      return;
    }
    setState(
      () => _consumedAt = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    Navigator.of(context).pop(
      FoodDiaryEntry(
        id: widget.entry?.id ?? 0,
        title: _titleController.text.trim(),
        quantity: _quantityController.text.trim(),
        mealType: _mealType,
        consumedAt: _consumedAt,
        notes: _notesController.text.trim(),
      ),
    );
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
                widget.entry == null
                    ? 'Add consumed meal'
                    : 'Edit consumed meal',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Meal or food'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a meal'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: 'Quantity',
                  hintText: 'For example, 1 bowl or 150 g',
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a quantity'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<MealType>(
                initialValue: _mealType,
                decoration: const InputDecoration(labelText: 'Meal time'),
                items: MealType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _mealType = value!),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickDateTime,
                icon: const Icon(Icons.schedule),
                label: Text(DateFormat.yMMMd().add_jm().format(_consumedAt)),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              AppButton(
                label: widget.entry == null ? 'Save entry' : 'Save changes',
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
