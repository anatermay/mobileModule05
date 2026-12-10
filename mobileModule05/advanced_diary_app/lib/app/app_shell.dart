
import 'package:material_ui/material_ui.dart';

import 'package:advanced_diary_app/pages/diary_page.dart';
import 'package:advanced_diary_app/pages/calendar_page.dart';
import 'package:advanced_diary_app/pages/statistics_page.dart';
import 'package:advanced_diary_app/pages/profile_page.dart';

import 'package:advanced_diary_app/services/auth_service.dart';
import 'package:advanced_diary_app/user_interface/themes_manager.dart';
import 'package:advanced_diary_app/user_interface/theme_controller.dart';
import 'package:advanced_diary_app/pages/entry_editor_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedDestination = 0;
  int _selectedIndex = 0;

  final ThemeController _themeController = ThemeController.instance;

  @override
  void initState() {
    super.initState();

    final user = AuthService().currentUser;

    if (user != null) {
      _themeController.loadForUser(user.uid);
    }
  }

  static const List<Widget> _pages = [
    ProfilePage(),
    DiaryPage(),
    CalendarPage(),
    StatisticsPage()
  ];

  static const List<String> _titles = [
    'My Profile',
    'My Diary',
    'Calendar',
    'Statistics'
  ];

  String _themeName(AvailableThemes theme) {
    return switch (theme) {
      AvailableThemes.main => 'AnaTerMay',
      AvailableThemes.darkacademy => 'Dark Academy',
      AvailableThemes.grimoire => 'Grimoire',
      AvailableThemes.minimalist => 'Minimalist',
      AvailableThemes.blackveilbrides => 'Black Veil Brides',
      AvailableThemes.imminence => 'Imminence',
      AvailableThemes.motionlessinwhite => 'Motionless in White',
      AvailableThemes.nirvana => 'Nirvana',
      AvailableThemes.pinkFloyd => 'Pink Floyd',
      AvailableThemes.spiritbox => 'Spiritbox',
      AvailableThemes.theprettyreckless => 'The Pretty Reckless',
      AvailableThemes.threedaysgrace => 'Three Days Grace',
    };
  }

  void _showAppearanceSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: FractionallySizedBox(
            heightFactor: 0.75,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Row(
                    children: [
                      const Icon(Icons.palette_outlined),
                      const SizedBox(width: 12),
                      Text(
                        'Appearance',
                        style: Theme.of(sheetContext).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ValueListenableBuilder<AvailableThemes>(
                    valueListenable: _themeController.currentTheme,
                    builder: (sheetBuilderContext, selectedTheme, child) {
                      return ListView(
                        children: AvailableThemes.values.map((theme) {
                          final isSelected = theme == selectedTheme;

                          return ListTile(
                            title: Text(_themeName(theme)),
                            leading: Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                            ),
                            trailing: isSelected
                                ? const Icon(Icons.check)
                                : null,
                            selected: isSelected,
                            onTap: () async {
                              try {
                                await _themeController.setTheme(theme);

                                if (!mounted) return;

                                if (sheetContext.mounted) {
                                  Navigator.pop(sheetContext);
                                }
                              } catch (error) {
                                if (!mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Could not save appearance: $error'),
                                  ),
                                );
                              }
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sign out'),
          content: const Text(
            'Are you sure you want to sign out?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Sign out'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      _themeController.resetForSignedOut();
      await AuthService().signOut();
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not sign out: $error'),
        ),
      );
    }
  }

  Future<void> _openEntryEditor() async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const EntryEditorPage(),
      ),
    );

    if (!mounted) return;

    if (saved == true) {
      setState(() {
        _selectedIndex = 0;
        _selectedDestination = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: [
          IconButton(
            tooltip: 'Appearance',
            icon: const Icon(Icons.palette_outlined),
            onPressed: _showAppearanceSheet,
          ),
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: _signOut,
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedDestination,
        onDestinationSelected: (index) {
          if (index == 2) {
            _openEntryEditor();
            return;
          }
          setState(() {
            _selectedDestination = index;
            _selectedIndex = index > 2 ? index - 1 : index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Diary',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_outlined),
            selectedIcon: Icon(Icons.add),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Calendar',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}
