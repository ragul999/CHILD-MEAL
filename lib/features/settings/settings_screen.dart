import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../data/models/app_settings.dart';
import '../../data/models/child_profile.dart';
import '../../data/repositories/data_backup_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/reminder_settings_repository.dart';
import '../../data/services/notification_service.dart';
import '../reminders/reminder_settings_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    required this.settingsRepository,
    required this.profileRepository,
    required this.backupRepository,
    required this.onThemeChanged,
    required this.onProfileChanged,
    super.key,
  });

  final SettingsRepository settingsRepository;
  final ChildProfileRepository profileRepository;
  final DataBackupRepository backupRepository;
  final ValueChanged<AppThemePreference> onThemeChanged;
  final ValueChanged<int?> onProfileChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppSettings? _settings;
  List<ChildProfile> _profiles = [];
  bool _busy = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = await widget.settingsRepository.load();
    final profiles = await widget.profileRepository.loadProfiles();
    if (mounted) {
      setState(() {
        _settings = settings;
        _profiles = profiles;
      });
    }
  }

  Future<void> _setTheme(AppThemePreference theme) async {
    await widget.settingsRepository.saveTheme(theme);
    setState(() => _settings = _settings!.copyWith(theme: theme));
    widget.onThemeChanged(theme);
  }

  Future<void> _setProfile(int? profileId) async {
    await widget.settingsRepository.saveActiveProfile(profileId);
    setState(
      () => _settings = AppSettings(
        theme: _settings!.theme,
        activeProfileId: profileId,
      ),
    );
    widget.onProfileChanged(profileId);
  }

  Future<void> _saveFile({
    required String fileName,
    required String contents,
  }) async {
    setState(() => _busy = true);
    try {
      final uri = await FilePicker.saveFile(
        dialogTitle: 'Save data',
        fileName: fileName,
        bytes: utf8.encode(contents),
      );
      if (mounted) {
        setState(
          () =>
              _message = uri == null ? 'Save cancelled.' : 'Data saved to $uri',
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _message = 'Data could not be saved.');
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _exportData() async {
    final json = await widget.backupRepository.exportJson();
    await _saveFile(fileName: 'child-meal-data.json', contents: json);
  }

  Future<void> _createBackup() async {
    final json = await widget.backupRepository.exportJson();
    await _saveFile(fileName: 'child-meal-backup.json', contents: json);
  }

  Future<void> _restoreBackup() async {
    setState(() => _busy = true);
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      final bytes = files.isEmpty ? null : await files.first.readAsBytes();
      if (bytes == null) {
        if (mounted) {
          setState(() => _message = 'Restore cancelled.');
        }
        return;
      }
      await widget.backupRepository.restoreJson(utf8.decode(bytes));
      if (mounted) {
        setState(() => _message = 'Backup restored successfully.');
      }
    } catch (_) {
      if (mounted) {
        setState(() => _message = 'Backup could not be restored.');
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _openReminders() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ReminderSettingsScreen(
          settingsRepository: ReminderSettingsRepository(),
          notificationService: NotificationService(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = _settings;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: settings == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              children: [
                Text(
                  'Appearance',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                SegmentedButton<AppThemePreference>(
                  segments: const [
                    ButtonSegment(
                      value: AppThemePreference.system,
                      label: Text('System'),
                    ),
                    ButtonSegment(
                      value: AppThemePreference.light,
                      label: Text('Light'),
                    ),
                    ButtonSegment(
                      value: AppThemePreference.dark,
                      label: Text('Dark'),
                    ),
                  ],
                  selected: {settings.theme},
                  onSelectionChanged: (selection) => _setTheme(selection.first),
                ),
                const SizedBox(height: 24),
                Text(
                  'Child profile',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int?>(
                  initialValue: settings.activeProfileId,
                  decoration: const InputDecoration(labelText: 'Active child'),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('First profile'),
                    ),
                    ..._profiles.map(
                      (profile) => DropdownMenuItem<int?>(
                        value: profile.id,
                        child: Text(profile.name),
                      ),
                    ),
                  ],
                  onChanged: _setProfile,
                ),
                const SizedBox(height: 24),
                Text(
                  'Notifications',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text('Meal and hydration reminders'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _openReminders,
                ),
                const SizedBox(height: 24),
                Text('Privacy', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Child Meal Planner stores app data locally on this device. '
                      'Authentication is local demo authentication, and no '
                      'plain-text passwords are stored. Exported backups contain '
                      'profile and meal data, so keep them in a secure location.',
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text('Data', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _busy ? null : _exportData,
                  icon: const Icon(Icons.file_download_outlined),
                  label: const Text('Export data'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _createBackup,
                  icon: const Icon(Icons.backup_outlined),
                  label: const Text('Create backup'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _restoreBackup,
                  icon: const Icon(Icons.restore_outlined),
                  label: const Text('Restore backup'),
                ),
                if (_message != null) ...[
                  const SizedBox(height: 12),
                  Text(_message!, textAlign: TextAlign.center),
                ],
              ],
            ),
    );
  }
}
