import 'package:flutter/material.dart';

import '../../data/models/reminder_settings.dart';
import '../../data/repositories/reminder_settings_repository.dart';
import '../../data/services/notification_service.dart';

class ReminderSettingsScreen extends StatefulWidget {
  const ReminderSettingsScreen({
    required this.settingsRepository,
    required this.notificationService,
    super.key,
  });

  final ReminderSettingsRepository settingsRepository;
  final NotificationService notificationService;

  @override
  State<ReminderSettingsScreen> createState() => _ReminderSettingsScreenState();
}

class _ReminderSettingsScreenState extends State<ReminderSettingsScreen> {
  ReminderSettings? _settings;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = await widget.settingsRepository.load();
    if (mounted) {
      setState(() => _settings = settings);
    }
  }

  Future<void> _save(ReminderSettings settings) async {
    setState(() {
      _settings = settings;
      _saving = true;
    });
    try {
      await widget.settingsRepository.save(settings);
      await widget.notificationService.applySettings(settings);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reminder settings could not be saved.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _pickTime(bool meal) async {
    final settings = _settings!;
    final initial = TimeOfDay(
      hour: meal ? settings.mealHour : settings.hydrationHour,
      minute: meal ? settings.mealMinute : settings.hydrationMinute,
    );
    final time = await showTimePicker(context: context, initialTime: initial);
    if (time == null) {
      return;
    }
    await _save(
      meal
          ? settings.copyWith(mealHour: time.hour, mealMinute: time.minute)
          : settings.copyWith(
              hydrationHour: time.hour,
              hydrationMinute: time.minute,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = _settings;
    return Scaffold(
      appBar: AppBar(title: const Text('Reminder settings')),
      body: settings == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  'Optional reminders',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose when to receive gentle meal and hydration reminders.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 18),
                SwitchListTile(
                  value: settings.mealEnabled,
                  title: const Text('Meal reminder'),
                  subtitle: Text(
                    '${settings.mealHour.toString().padLeft(2, '0')}:'
                    '${settings.mealMinute.toString().padLeft(2, '0')}',
                  ),
                  onChanged: _saving
                      ? null
                      : (value) => _save(settings.copyWith(mealEnabled: value)),
                ),
                ListTile(
                  enabled: !_saving,
                  leading: const Icon(Icons.schedule),
                  title: const Text('Meal reminder time'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickTime(true),
                ),
                const Divider(),
                SwitchListTile(
                  value: settings.hydrationEnabled,
                  title: const Text('Hydration reminder'),
                  subtitle: Text(
                    '${settings.hydrationHour.toString().padLeft(2, '0')}:'
                    '${settings.hydrationMinute.toString().padLeft(2, '0')}',
                  ),
                  onChanged: _saving
                      ? null
                      : (value) =>
                            _save(settings.copyWith(hydrationEnabled: value)),
                ),
                ListTile(
                  enabled: !_saving,
                  leading: const Icon(Icons.schedule),
                  title: const Text('Hydration reminder time'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _pickTime(false),
                ),
              ],
            ),
    );
  }
}
