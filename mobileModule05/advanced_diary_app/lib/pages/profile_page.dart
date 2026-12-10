
import 'package:material_ui/material_ui.dart';

import 'package:advanced_diary_app/services/auth_service.dart';
import 'package:advanced_diary_app/user_interface/themes_manager.dart';
import 'package:advanced_diary_app/user_interface/theme_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  String _themeName(AvailableThemes theme) {
    return switch (theme) {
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
  }

  Future<void> _signOut(BuildContext context) async {
    try {
      ThemeController.instance.resetForSignedOut();
      await AuthService().signOut();
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not sign out: $error'),
        ),
      );
    }
  }

  void _showThemeSelector(BuildContext context) {
    final controller = ThemeController.instance;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ValueListenableBuilder<AvailableThemes>(
            valueListenable: controller.currentTheme,
            builder: (context, selectedTheme, child) {
              Widget buildThemeOption(
                AvailableThemes theme,
              ) {
                final isSelected = selectedTheme == theme;

                return ListTile(
                  title: Text(_themeName(theme)),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle)
                      : const Icon(Icons.circle_outlined),
                  selected: isSelected,
                  onTap: () async {
                    try {
                      await controller.setTheme(theme);

                      if (!sheetContext.mounted) return;

                      Navigator.pop(sheetContext);
                    } catch (error) {
                      if (!context.mounted) return;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Could not save appearance: $error'),
                        ),
                      );
                    }
                  },
                );
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.only(
                  top: 16,
                  bottom: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      child: Text(
                        'Choose your appearance',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),

                    const Divider(),

                    ListTile(
                      title: const Text('MAIN'),
                    ),
                    buildThemeOption(AvailableThemes.main),

                    const Divider(),

                    ListTile(
                      title: const Text('AESTHETICS'),
                    ),
                    buildThemeOption(AvailableThemes.darkacademy),
                    buildThemeOption(AvailableThemes.grimoire),
                    buildThemeOption(AvailableThemes.minimalist),

                    const Divider(),

                    ListTile(
                      title: const Text('MUSIC GROUPS'),
                    ),
                    buildThemeOption(AvailableThemes.blackveilbrides),
                    buildThemeOption(AvailableThemes.imminence),
                    buildThemeOption(AvailableThemes.motionlessinwhite),
                    buildThemeOption(AvailableThemes.nirvana),
                    buildThemeOption(AvailableThemes.pinkFloyd),
                    buildThemeOption(AvailableThemes.spiritbox),
                    buildThemeOption(AvailableThemes.theprettyreckless),
                    buildThemeOption(AvailableThemes.threedaysgrace),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final typography = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final themeController = ThemeController.instance;

    if (user == null) {
      return const Center(
        child: Text('No authenticated user found.'),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              Icons.person_outline,
              size: 48,
              color: colors.onPrimaryContainer,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'My Profile',
            style: typography.headlineSmall,
          ),

          const SizedBox(height: 24),

          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Name'),
            subtitle: Text(
              user.displayName ?? 'Not available',
            ),
          ),

          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: const Text('Email'),
            subtitle: Text(
              user.email ?? 'Not available',
            ),
          ),

          ListTile(
            leading: const Icon(Icons.verified_user_outlined),
            title: const Text('Account status'),
            subtitle: const Text('Authenticated'),
          ),

          const Divider(height: 32),

          // Entries preview

          //const Divider(height: 32),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'APPEARANCE',
              style: typography.titleMedium,
            ),
          ),

          const SizedBox(height: 8),

          ValueListenableBuilder<AvailableThemes>(
            valueListenable: themeController.currentTheme,
            builder: (context, selectedTheme, child) {
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Application theme'),
                  subtitle: Text(_themeName(selectedTheme)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showThemeSelector(context),
                ),
              );
            },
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
  }
}
