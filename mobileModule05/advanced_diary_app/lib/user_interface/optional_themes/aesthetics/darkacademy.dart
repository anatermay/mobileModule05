
import 'package:material_ui/material_ui.dart';
import '../../themes_variables.dart';


class GazetteColors {
  static const obsidian = Color(0xFF17251F);
  static const burgundy = Color(0xFF713F49);
  static const agedGold = Color(0xFFB99A62);
  static const vintageSilver = Color(0xFFA6ADAA);
  static const antiquePaper = Color(0xFFE6DEC9);
  static const editorialWhite = Color(0xFFF3F0E8);
  static const primaryText = Color(0xFF202A24);
  static const secondaryText = Color(0xFF69756C);
  static const inverseText = Color(0xFFF3F0E8);
  static const divider = Color(0xFF9B9A7D);
  static const subtleSurface = Color(0xFFD8D8C7);
}

class GazetteTypography {
  static const String mastheadFont = 'Cormorant Garamond';
  static const String bodyFont = 'Manrope';
  static const String metadataFont = 'IBM Plex Mono';

  static const TextStyle masthead = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 40,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.8,
    color: GazetteColors.agedGold,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 29,
    fontWeight: FontWeight.w600,
    height: 1.2,
    color: GazetteColors.primaryText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 23,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
    color: GazetteColors.burgundy,
  );

  static const TextStyle editorialDeck = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 19,
    fontStyle: FontStyle.italic,
    height: 1.5,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: 16,
    height: 1.65,
    color: GazetteColors.primaryText,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    height: 1.55,
    color: GazetteColors.primaryText,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    height: 1.5,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: bodyFont,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.4,
    color: GazetteColors.inverseText,
  );

  static const TextStyle metadata = TextStyle(
    fontFamily: metadataFont,
    fontSize: 10,
    letterSpacing: 1.3,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle issueLabel = TextStyle(
    fontFamily: metadataFont,
    fontSize: 10,
    letterSpacing: 2.2,
    fontWeight: FontWeight.w600,
    color: GazetteColors.agedGold,
  );

  static const TextStyle personalQuote = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 21,
    fontStyle: FontStyle.italic,
    height: 1.55,
    color: GazetteColors.burgundy,
  );
}

const ThemeVariables darkAcademyTheme = ThemeVariables(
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
