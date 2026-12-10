
import 'package:material_ui/material_ui.dart';
import 'themes_manager.dart';
import 'user_preferences.dart';


class ThemeController {
  ThemeController._();

  Future<void> setTheme(AvailableThemes theme) async {
    final uid = _activeUid;

    if (uid == null) {
      throw StateError('No authenticated user.');
    }

    await setThemeForUser(uid, theme);
  }

  static final ThemeController instance = ThemeController._();

  final UserPreferences _preferences = UserPreferences();

  final ValueNotifier<AvailableThemes> currentTheme =
      ValueNotifier<AvailableThemes>(AvailableThemes.main);

  String? _activeUid;
  int _loadGeneration = 0;
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  Future<void> loadForUser(String uid) async {
    final generation = ++_loadGeneration;

    _activeUid = uid;
    _isLoaded = false;

    try {
      final savedAppearance =
          await _preferences.getAppearance(uid);

      if (generation != _loadGeneration || _activeUid != uid) {
        return;
      }

      final selectedTheme = AvailableThemes.values.firstWhere(
        (theme) => theme.name == savedAppearance,
        orElse: () => AvailableThemes.main,
      );

      currentTheme.value = selectedTheme;
    } finally {
      if (generation == _loadGeneration && _activeUid == uid) {
        _isLoaded = true;
      }
    }
  }

  Future<void> setThemeForUser(
    String uid,
    AvailableThemes theme,
  ) async {
    if (_activeUid != uid || !_isLoaded) {
      await loadForUser(uid);
    }

    if (_activeUid != uid || !_isLoaded) return;

    final previousTheme = currentTheme.value;

    currentTheme.value = theme;

    try {
      await _preferences.saveAppearance(uid, theme.name);
    } catch (_) {
      currentTheme.value = previousTheme;
      rethrow;
    }
  }

  void resetForSignedOut() {
    _loadGeneration++;
    _activeUid = null;
    _isLoaded = false;
    currentTheme.value = AvailableThemes.main;
  }
}
