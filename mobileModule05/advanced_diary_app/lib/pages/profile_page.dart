import 'package:material_ui/material_ui.dart';
import 'package:advanced_diary_app/models/diary_entry.dart';
import 'package:advanced_diary_app/pages/entry_detail_page.dart';
import 'package:advanced_diary_app/pages/entry_editor_page.dart';
import 'package:advanced_diary_app/repositories/diary_repository.dart';
import 'package:advanced_diary_app/services/auth_service.dart';
import 'package:advanced_diary_app/user_interface/themes_manager.dart';
import 'package:advanced_diary_app/user_interface/theme_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  String _themeName(AvailableThemes theme) => switch (theme) {
    AvailableThemes.main => 'Diary App',
    AvailableThemes.darkacademy => 'Dark Academy',
    AvailableThemes.grimoire => 'Grimoire',
    AvailableThemes.minimalist => 'Minimalist',
    AvailableThemes.blackveilbrides => 'Black Veil Brides',
    AvailableThemes.imminence => 'Imminence',
    AvailableThemes.motionlessinwhite => 'Motionless In White',
    AvailableThemes.nirvana => 'Nirvana',
    AvailableThemes.pinkFloyd => 'Pink Floyd',
    AvailableThemes.spiritbox => 'Spiritbox',
    AvailableThemes.theprettyreckless => 'The Pretty Reckless',
    AvailableThemes.threedaysgrace => 'Three Days Grace',
  };

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Map<String, int> _feelingCounts(List<DiaryEntry> entries) {
    final counts = <String, int>{};
    for (final entry in entries) {
      counts.update(entry.feeling, (count) => count + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Future<void> _signOut(BuildContext context) async {
    try {
      ThemeController.instance.resetForSignedOut();
      await AuthService().signOut();
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not sign out: $error')),
      );
    }
  }

  void _showThemeSelector(BuildContext context) {
    final controller = ThemeController.instance;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ValueListenableBuilder<AvailableThemes>(
          valueListenable: controller.currentTheme,
          builder: (context, selectedTheme, child) {
            Widget option(AvailableThemes theme) {
              final selected = selectedTheme == theme;
              return ListTile(
                title: Text(_themeName(theme)),
                trailing: Icon(selected ? Icons.check_circle : Icons.circle_outlined),
                selected: selected,
                onTap: () async {
                  try {
                    await controller.setTheme(theme);
                    if (sheetContext.mounted) Navigator.pop(sheetContext);
                  } catch (error) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not save appearance: $error')),
                    );
                  }
                },
              );
            }

            return ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.only(top: 16, bottom: 24),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Text('Choose your appearance', style: Theme.of(context).textTheme.titleLarge),
                ),
                const Divider(),
                const ListTile(title: Text('MAIN')),
                option(AvailableThemes.main),
                const Divider(),
                const ListTile(title: Text('AESTHETICS')),
                option(AvailableThemes.darkacademy),
                option(AvailableThemes.grimoire),
                option(AvailableThemes.minimalist),
                const Divider(),
                const ListTile(title: Text('MUSIC GROUPS')),
                option(AvailableThemes.blackveilbrides),
                option(AvailableThemes.imminence),
                option(AvailableThemes.motionlessinwhite),
                option(AvailableThemes.nirvana),
                option(AvailableThemes.pinkFloyd),
                option(AvailableThemes.spiritbox),
                option(AvailableThemes.theprettyreckless),
                option(AvailableThemes.threedaysgrace),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _addEntry(BuildContext context) async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const EntryEditorPage()),
    );
  }

  Future<void> _openEntry(BuildContext context, DiaryEntry entry) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => EntryDetailPage(entry: entry)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final typography = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final controller = ThemeController.instance;
    if (user == null) return const Center(child: Text('No authenticated user found.'));

    return StreamBuilder<List<DiaryEntry>>(
      stream: DiaryRepository().getEntries(user.uid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Could not load diary entries: ${snapshot.error}'));
        }
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

        final entries = snapshot.data!;
        final latest = entries.take(2).toList();
        final feelings = _feelingCounts(entries).entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: Column(children: [
                CircleAvatar(
                  radius: 42,
                  backgroundColor: colors.primaryContainer,
                  child: Icon(Icons.person_outline, size: 48, color: colors.onPrimaryContainer),
                ),
                const SizedBox(height: 20),
                Text('My Profile', style: typography.headlineSmall),
              ])),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Name'),
                subtitle: Text(user.displayName ?? 'Not available'),
              ),
              ListTile(
                leading: const Icon(Icons.email_outlined),
                title: const Text('Email'),
                subtitle: Text(user.email ?? 'Not available'),
              ),
              ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: const Text('Account status'),
                subtitle: const Text('Authenticated'),
              ),
              const Divider(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('MY LATEST ENTRIES', style: typography.titleMedium),
                  Text('${entries.length} total', style: typography.labelLarge),
                ],
              ),
              const SizedBox(height: 8),
              if (latest.isEmpty)
                const Card(child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('You have no diary entries yet. Add your first entry!'),
                ))
              else
                ...latest.map((entry) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.menu_book_outlined),
                    title: Text(entry.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    subtitle: Text('${_formatDate(entry.date)} · ${entry.feeling}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openEntry(context, entry),
                  ),
                )),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => _addEntry(context),
                icon: const Icon(Icons.add),
                label: const Text('Add new entry'),
              ),
              const Divider(height: 40),
              Text('FEELINGS', style: typography.titleMedium),
              const SizedBox(height: 8),
              if (entries.isEmpty)
                const Text('Feeling statistics will appear here after you add entries.')
              else
                ...feelings.map((item) {
                  final ratio = item.value / entries.length;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.key),
                            Text('${(ratio * 100).toStringAsFixed(1)}%'),
                          ],
                        ),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(value: ratio),
                      ],
                    ),
                  );
                }),
              const Divider(height: 40),
              Text('APPEARANCE', style: typography.titleMedium),
              const SizedBox(height: 8),
              ValueListenableBuilder<AvailableThemes>(
                valueListenable: controller.currentTheme,
                builder: (context, selectedTheme, child) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: const Text('Application theme'),
                    subtitle: Text(_themeName(selectedTheme)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showThemeSelector(context),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () => _signOut(context),
                icon: const Icon(Icons.logout),
                label: const Text('Sign out'),
              ),
            ],
          ),
        );
      },
    );
  }
}
