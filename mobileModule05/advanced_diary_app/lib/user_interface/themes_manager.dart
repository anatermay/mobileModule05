
import 'package:material_ui/material_ui.dart';

import 'optional_themes/anatermay.dart';
import 'optional_themes/aesthetics/darkacademy.dart';
import 'optional_themes/aesthetics/grimoire.dart';
import 'optional_themes/aesthetics/minimalist.dart';
import 'optional_themes/music_groups/blackveilbrides.dart';
import 'optional_themes/music_groups/imminence.dart';
import 'optional_themes/music_groups/motionlessinwhite.dart';
import 'optional_themes/music_groups/nirvana.dart';
import 'optional_themes/music_groups/pinkfloyd.dart';
import 'optional_themes/music_groups/spiritbox.dart';
import 'optional_themes/music_groups/theprettyreckless.dart';
import 'optional_themes/music_groups/threedaysgrace.dart';
import 'themes_variables.dart';

enum AvailableThemes {
  main,
  darkacademy,
  grimoire,
  minimalist,
  blackveilbrides,
  imminence,
  motionlessinwhite,
  nirvana,
  pinkFloyd,
  spiritbox,
  theprettyreckless,
  threedaysgrace,
}

const Set<AvailableThemes> _darkThemes = {
  AvailableThemes.blackveilbrides,
  AvailableThemes.imminence,
  AvailableThemes.motionlessinwhite,
  AvailableThemes.pinkFloyd,
  AvailableThemes.spiritbox,
  AvailableThemes.theprettyreckless,
  AvailableThemes.threedaysgrace,
};

ThemeData toThemeData(
  ThemeVariables target, {
  bool dark = false,
}) {
  final background = dark ? target.obsidian : target.antiquePaper;
  final surface = dark ? target.subtleSurface : target.editorialWhite;
  final foreground = dark ? target.editorialWhite : target.primaryText;
  final secondary = dark ? target.vintageSilver : target.secondaryText;

  final scheme = ColorScheme(
    brightness: dark ? Brightness.dark : Brightness.light,
    primary: target.burgundy,
    onPrimary: target.inverseText,
    secondary: target.agedGold,
    onSecondary: target.obsidian,
    error: dark ? const Color(0xFFFF7777) : const Color(0xFFB3261E),
    onError: Colors.white,
    surface: surface,
    onSurface: foreground,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: scheme.brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: background,
    dividerColor: target.divider,

    textTheme: TextTheme(
      displayLarge: target.masthead.copyWith(color: foreground),
      headlineLarge: target.headline.copyWith(color: foreground),
      titleLarge: target.sectionTitle.copyWith(color: target.burgundy),
      titleMedium: target.editorialDeck.copyWith(color: foreground),
      bodyLarge: target.bodyLarge.copyWith(color: foreground),
      bodyMedium: target.bodyMedium.copyWith(color: foreground),
      bodySmall: target.bodySecondary.copyWith(color: secondary),
      labelLarge: target.buttonLabel.copyWith(color: target.inverseText),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: foreground,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: target.masthead.copyWith(color: foreground),
      iconTheme: IconThemeData(color: target.agedGold),
    ),

    cardTheme: CardThemeData(
      color: surface,
      elevation: dark ? 3 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: target.divider.withValues(alpha: 0.45)),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: target.burgundy,
        foregroundColor: target.inverseText,
        textStyle: target.buttonLabel,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(dark ? 4 : 10),
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: target.agedGold,
        textStyle: target.buttonLabel,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      labelStyle: TextStyle(color: secondary),
      hintStyle: TextStyle(color: secondary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: target.divider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: target.divider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: target.agedGold, width: 2),
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: surface,
      indicatorColor: target.burgundy.withValues(alpha: 0.22),
      elevation: 3,
      labelTextStyle: WidgetStatePropertyAll(
        target.metadata.copyWith(color: foreground),
      ),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        return IconThemeData(
          color: states.contains(WidgetState.selected)
              ? target.agedGold
              : secondary,
        );
      }),
    ),

    dividerTheme: DividerThemeData(
      color: target.divider,
      thickness: 0.7,
    ),

    iconTheme: IconThemeData(color: target.agedGold),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: target.burgundy,
      foregroundColor: target.inverseText,
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: target.obsidian,
      contentTextStyle: target.bodyMedium.copyWith(
        color: target.editorialWhite,
      ),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: surface,
      titleTextStyle: target.sectionTitle.copyWith(color: foreground),
      contentTextStyle: target.bodyMedium.copyWith(color: foreground),
    ),
  );
}

ThemeData rebuildTheme(AvailableThemes target) {
  final variables = switch (target) {
    AvailableThemes.main => mainTheme,
    AvailableThemes.darkacademy => darkAcademyTheme,
    AvailableThemes.grimoire => grimoireTheme,
    AvailableThemes.minimalist => minimalistTheme,
    AvailableThemes.blackveilbrides => blackVeilBridesTheme,
    AvailableThemes.imminence => imminenceTheme,
    AvailableThemes.motionlessinwhite => motionlessTheme,
    AvailableThemes.nirvana => nirvanaTheme,
    AvailableThemes.pinkFloyd => pinkFloydTheme,
    AvailableThemes.spiritbox => spiritboxTheme,
    AvailableThemes.theprettyreckless => prettyRecklessTheme,
    AvailableThemes.threedaysgrace => threeDaysGraceTheme,
  };

  return toThemeData(
    variables,
    dark: _darkThemes.contains(target),
  );
}
