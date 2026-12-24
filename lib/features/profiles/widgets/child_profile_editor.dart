import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/app_button.dart';
import '../../../data/models/child_profile.dart';

Future<ChildProfile?> showChildProfileEditor(BuildContext context) {
  return showModalBottomSheet<ChildProfile>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const ChildProfileEditor(),
  );
}

class ChildProfileEditor extends StatefulWidget {
  const ChildProfileEditor({super.key});

  @override
  State<ChildProfileEditor> createState() => _ChildProfileEditorState();
}

class _ChildProfileEditorState extends State<ChildProfileEditor> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _preferencesController = TextEditingController();
  final _allergiesController = TextEditingController();
  DateTime? _dateOfBirth;
  String? _imagePath;

  @override
  void dispose() {
    _nameController.dispose();
    _preferencesController.dispose();
    _allergiesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 18),
      lastDate: now,
      initialDate: DateTime(now.year - 5),
    );
    if (date != null) {
      setState(() => _dateOfBirth = date);
    }
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
      maxWidth: 800,
    );
    if (image != null) {
      setState(() => _imagePath = image.path);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate() || _dateOfBirth == null) {
      setState(() {});
      return;
    }
    final preferences = _split(_preferencesController.text);
    final allergies = _split(_allergiesController.text);
    Navigator.of(context).pop(
      ChildProfile(
        id: 0,
        name: _nameController.text.trim(),
        dateOfBirth: _dateOfBirth!,
        dietaryPreferences: preferences,
        allergies: allergies,
        imagePath: _imagePath,
      ),
    );
  }

  List<String> _split(String value) {
    return value
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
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
                'Add a child',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(
                  _imagePath == null
                      ? 'Add profile image'
                      : 'Change profile image',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Child’s name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a name'
                    : null,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.cake_outlined),
                label: Text(
                  _dateOfBirth == null
                      ? 'Choose date of birth'
                      : DateFormat.yMMMMd().format(_dateOfBirth!),
                ),
              ),
              if (_dateOfBirth == null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'Choose a date of birth',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _preferencesController,
                decoration: const InputDecoration(
                  labelText: 'Dietary preferences',
                  hintText: 'Vegetarian, low sugar',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _allergiesController,
                decoration: const InputDecoration(
                  labelText: 'Allergies',
                  hintText: 'Milk, nuts',
                ),
              ),
              const SizedBox(height: 20),
              AppButton(
                label: 'Save profile',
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
