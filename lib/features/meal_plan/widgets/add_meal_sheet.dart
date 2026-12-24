import 'package:flutter/material.dart';

import '../../../core/widgets/app_button.dart';
import '../../../data/models/meal.dart';

Future<Meal?> showAddMealSheet(
  BuildContext context, {
  required DateTime date,
  MealType initialType = MealType.breakfast,
  Meal? meal,
}) {
  return showModalBottomSheet<Meal>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) =>
        AddMealSheet(date: date, initialType: initialType, meal: meal),
  );
}

class AddMealSheet extends StatefulWidget {
  const AddMealSheet({
    required this.date,
    required this.initialType,
    this.meal,
    super.key,
  });

  final DateTime date;
  final MealType initialType;
  final Meal? meal;

  @override
  State<AddMealSheet> createState() => _AddMealSheetState();
}

class _AddMealSheetState extends State<AddMealSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();
  final _prepController = TextEditingController(text: '15');
  final _ingredientsController = TextEditingController();
  late MealType _type;

  @override
  void initState() {
    super.initState();
    _type = widget.meal?.type ?? widget.initialType;
    _titleController.text = widget.meal?.title ?? '';
    _notesController.text = widget.meal?.notes ?? '';
    _prepController.text = (widget.meal?.prepMinutes ?? 15).toString();
    _ingredientsController.text = widget.meal?.ingredients.join(', ') ?? '';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _prepController.dispose();
    _ingredientsController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final ingredients = _ingredientsController.text
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();

    final meal = Meal(
      id: widget.meal?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      notes: _notesController.text.trim(),
      type: _type,
      date: Meal.normalizeDate(widget.date),
      prepMinutes: int.parse(_prepController.text),
      ingredients: ingredients,
    );
    Navigator.of(context).pop(meal);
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
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                widget.meal == null ? 'Add a meal' : 'Edit meal',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Meal name',
                  hintText: 'For example, creamy tomato pasta',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a meal name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<MealType>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Meal type'),
                items: MealType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type.label),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _type = value!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Serving notes',
                  hintText: 'Anything helpful for this meal',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ingredientsController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Ingredients',
                  hintText: 'Separate ingredients with commas',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prepController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Prep time',
                  suffixText: 'minutes',
                ),
                validator: (value) {
                  final minutes = int.tryParse(value ?? '');
                  if (minutes == null || minutes <= 0) {
                    return 'Enter a valid prep time';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              AppButton(
                onPressed: _submit,
                icon: Icons.add,
                label: widget.meal == null ? 'Add to plan' : 'Save changes',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
