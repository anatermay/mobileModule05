
import 'package:material_ui/material_ui.dart';
import '../themes_variables.dart';


class GazetteColors {
  static const obsidian = Color(0xFF111014);
  static const burgundy = Color(0xFF681D32);
  static const agedGold = Color(0xFFB49A70);
  static const vintageSilver = Color(0xFFA6A6A6);
  static const antiquePaper = Color(0xFFD5D0C8);
  static const editorialWhite = Color(0xFFF5F5F3);
  static const primaryText = Color(0xFF171416);
  static const secondaryText = Color(0xFF625B5B);
  static const inverseText = Color(0xFFF5F5F3);
  static const divider = Color(0xFFB0A79E);
  static const subtleSurface = Color(0xFFE5E1DA);
}


class GazetteTypography {
  static const String _editorialFont = 'Cormorant Garamond';
  static const String _uiFont = 'Manrope';
  static const String _monoFont = 'IBM Plex Mono';

  // MASTHEAD & EDITORIAL HEADLINES

  static const TextStyle masthead = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 42,
    fontWeight: FontWeight.w700,
    color: GazetteColors.obsidian,
    height: 1.0,
    letterSpacing: -1.0,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: GazetteColors.obsidian,
    height: 1.1,
    letterSpacing: -0.4,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 25,
    fontWeight: FontWeight.w600,
    color: GazetteColors.burgundy,
    height: 1.2,
  );

  static const TextStyle editorialDeck = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 19,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: GazetteColors.secondaryText,
    height: 1.4,
  );

  // BODY & READING

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: GazetteColors.primaryText,
    height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: GazetteColors.primaryText,
    height: 1.5,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: GazetteColors.secondaryText,
    height: 1.45,
  );

  // INTERFACE

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.6,
  );

  // EDITORIAL METADATA

  static const TextStyle metadata = TextStyle(
    fontFamily: _monoFont,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: GazetteColors.secondaryText,
    letterSpacing: 0.3,
  );

  static const TextStyle issueLabel = TextStyle(
    fontFamily: _monoFont,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: GazetteColors.burgundy,
    letterSpacing: 1.0,
  );

  // QUOTES & SIGNATURE

  static const TextStyle personalQuote = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 22,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: GazetteColors.burgundy,
    height: 1.4,
  );
}

// MAIN THEME
const ThemeVariables mainTheme = ThemeVariables(
  // COLORS
  obsidian: GazetteColors.obsidian,
  burgundy: GazetteColors.burgundy,
  agedGold: GazetteColors.agedGold,
  vintageSilver: GazetteColors.vintageSilver,
  antiquePaper: GazetteColors.antiquePaper,
  editorialWhite: GazetteColors.editorialWhite,
  primaryText: GazetteColors.primaryText,
  secondaryText: GazetteColors.secondaryText,
  inverseText: GazetteColors.inverseText,
  divider: GazetteColors.divider,
  subtleSurface: GazetteColors.subtleSurface,

  // TYPOGRAPHY
  masthead: GazetteTypography.masthead,
  headline: GazetteTypography.headline,
  sectionTitle: GazetteTypography.sectionTitle,
  editorialDeck: GazetteTypography.editorialDeck,
  bodyLarge: GazetteTypography.bodyLarge,
  bodyMedium: GazetteTypography.bodyMedium,
  bodySecondary: GazetteTypography.bodySecondary,
  buttonLabel: GazetteTypography.buttonLabel,
  metadata: GazetteTypography.metadata,
  issueLabel: GazetteTypography.issueLabel,
  personalQuote: GazetteTypography.personalQuote,
);
