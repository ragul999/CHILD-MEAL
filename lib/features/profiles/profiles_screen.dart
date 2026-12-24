import 'dart:io';

import 'package:flutter/material.dart';

import '../../data/models/child_profile.dart';
import '../../data/repositories/child_profile_repository.dart';
import '../../data/repositories/growth_repository.dart';
import '../allergy/allergy_management_screen.dart';
import '../growth/growth_screen.dart';
import 'age_suggestions_screen.dart';
import 'widgets/child_profile_editor.dart';

class ProfilesScreen extends StatefulWidget {
  const ProfilesScreen({
    required this.repository,
    this.growthRepository,
    super.key,
  });

  final ChildProfileRepository repository;
  final GrowthRepository? growthRepository;

  @override
  State<ProfilesScreen> createState() => _ProfilesScreenState();
}

class _ProfilesScreenState extends State<ProfilesScreen> {
  List<ChildProfile> _profiles = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final profiles = await widget.repository.loadProfiles();
      if (mounted) {
        setState(() {
          _profiles = profiles;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _error = 'Child profiles could not be loaded.';
          _loading = false;
        });
      }
    }
  }

  Future<void> _addProfile() async {
    final profile = await showChildProfileEditor(context);
    if (profile == null) {
      return;
    }
    try {
      final saved = await widget.repository.addProfile(
        name: profile.name,
        dateOfBirth: profile.dateOfBirth,
        dietaryPreferences: profile.dietaryPreferences,
        allergies: profile.allergies,
        imagePath: profile.imagePath,
      );
      setState(() => _profiles = [..._profiles, saved]);
    } catch (_) {
      setState(() => _error = 'The child profile could not be saved.');
    }
  }

  Future<void> _deleteProfile(ChildProfile profile) async {
    try {
      await widget.repository.deleteProfile(profile.id);
      setState(
        () => _profiles = _profiles
            .where((item) => item.id != profile.id)
            .toList(),
      );
    } catch (_) {
      setState(() => _error = 'The child profile could not be deleted.');
    }
  }

  Future<void> _manageAllergies(ChildProfile profile) async {
    final updated = await Navigator.of(context).push<ChildProfile>(
      MaterialPageRoute(
        builder: (_) => AllergyManagementScreen(
          profile: profile,
          repository: widget.repository,
        ),
      ),
    );
    if (updated != null) {
      setState(
        () => _profiles = _profiles
            .map((item) => item.id == updated.id ? updated : item)
            .toList(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Child profiles')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              children: [
                Text(
                  'My children',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'Personalize meal ideas for each child.',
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
                if (_profiles.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Add your first child profile to personalize meal planning.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  ..._profiles.map(
                    (profile) => Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: profile.imagePath == null
                              ? null
                              : FileImage(File(profile.imagePath!)),
                          child: profile.imagePath == null
                              ? Text(
                                  profile.name.characters.first.toUpperCase(),
                                )
                              : null,
                        ),
                        title: Text(profile.name),
                        subtitle: Text(
                          '${profile.age} years old'
                          '${profile.ageCategory == null ? '' : ' • ${profile.ageCategory!.label}'}'
                          '${profile.dietaryPreferences.isEmpty ? '' : '\n${profile.dietaryPreferences.join(', ')}'}'
                          '${profile.allergies.isEmpty ? '' : '\nAllergies: ${profile.allergies.join(', ')}'}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Manage allergies',
                              onPressed: () => _manageAllergies(profile),
                              icon: const Icon(Icons.warning_amber_outlined),
                            ),
                            IconButton(
                              tooltip: 'Age-based food suggestions',
                              onPressed: profile.ageCategory == null
                                  ? null
                                  : () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => AgeSuggestionsScreen(
                                          profile: profile,
                                          category: profile.ageCategory!,
                                        ),
                                      ),
                                    ),
                              icon: const Icon(Icons.restaurant_menu),
                            ),
                            IconButton(
                              tooltip: 'Growth tracking',
                              onPressed: widget.growthRepository == null
                                  ? null
                                  : () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => GrowthScreen(
                                          profile: profile,
                                          repository: widget.growthRepository!,
                                        ),
                                      ),
                                    ),
                              icon: const Icon(Icons.show_chart),
                            ),
                            IconButton(
                              tooltip: 'Delete profile',
                              onPressed: () => _deleteProfile(profile),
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
        onPressed: _addProfile,
        icon: const Icon(Icons.person_add),
        label: const Text('Add child'),
      ),
    );
  }
}
