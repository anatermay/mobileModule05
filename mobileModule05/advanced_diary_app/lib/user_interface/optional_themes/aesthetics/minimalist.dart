
import 'package:material_ui/material_ui.dart';
import '../../themes_variables.dart';


class GazetteColors {
  static const obsidian = Color(0xFF181818);
  static const burgundy = Color(0xFF454545);
  static const agedGold = Color(0xFF777777);
  static const vintageSilver = Color(0xFFBDBDBD);
  static const antiquePaper = Color(0xFFF0F0F0);
  static const editorialWhite = Color(0xFFFFFFFF);
  static const primaryText = Color(0xFF202020);
  static const secondaryText = Color(0xFF707070);
  static const inverseText = Color(0xFFFFFFFF);
  static const divider = Color(0xFFD8D8D8);
  static const subtleSurface = Color(0xFFE7E7E7);
}

class GazetteTypography {
  static const String mastheadFont = 'Manrope';
  static const String bodyFont = 'Manrope';
  static const String metadataFont = 'IBM Plex Mono';

  static const TextStyle masthead = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.2,
    color: GazetteColors.obsidian,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    height: 1.2,
    letterSpacing: -0.5,
    color: GazetteColors.primaryText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: mastheadFont,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: GazetteColors.primaryText,
  );

  static const TextStyle editorialDeck = TextStyle(
    fontFamily: bodyFont,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFont,
    fontSize: 16,
    height: 1.6,
    color: GazetteColors.primaryText,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFont,
    fontSize: 14,
    height: 1.5,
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
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    color: GazetteColors.inverseText,
  );

  static const TextStyle metadata = TextStyle(
    fontFamily: metadataFont,
    fontSize: 10,
    letterSpacing: 0.8,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle issueLabel = TextStyle(
    fontFamily: metadataFont,
    fontSize: 9,
    letterSpacing: 1.8,
    color: GazetteColors.agedGold,
  );

  static const TextStyle personalQuote = TextStyle(
    fontFamily: bodyFont,
    fontSize: 18,
    fontWeight: FontWeight.w300,
    height: 1.5,
    color: GazetteColors.burgundy,
  );
}

const ThemeVariables minimalistTheme = ThemeVariables(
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
