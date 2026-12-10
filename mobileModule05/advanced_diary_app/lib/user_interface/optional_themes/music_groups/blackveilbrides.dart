
import 'package:material_ui/material_ui.dart';
import '../../themes_variables.dart';


class GazetteColors {
  static const obsidian = Color(0xFF09090D);
  static const burgundy = Color(0xFFB20F32);
  static const agedGold = Color(0xFFC09A55);
  static const vintageSilver = Color(0xFFD0D1DA);
  static const antiquePaper = Color(0xFF25232B);
  static const editorialWhite = Color(0xFFF4F0F2);
  static const primaryText = Color(0xFF17141B);
  static const secondaryText = Color(0xFFAAA4B0);
  static const inverseText = Color(0xFFFFFFFF);
  static const divider = Color(0xFF51404D);
  static const subtleSurface = Color(0xFF19171F);
}


class GazetteTypography {
  static const String mastheadFont = 'Cinzel';
  static const String bodyFont = 'Manrope';
  static const String metadataFont = 'IBM Plex Mono';

  static const TextStyle masthead = TextStyle(
    fontFamily: mastheadFont, fontSize: 36,
    fontWeight: FontWeight.w700, letterSpacing: 2.5,
    color: GazetteColors.editorialWhite,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: mastheadFont, fontSize: 27,
    fontWeight: FontWeight.w700, height: 1.2,
    color: GazetteColors.primaryText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: mastheadFont, fontSize: 20,
    fontWeight: FontWeight.w700, letterSpacing: 1.4,
    color: GazetteColors.burgundy,
  );

  static const TextStyle editorialDeck = TextStyle(
    fontFamily: bodyFont, fontSize: 16,
    fontWeight: FontWeight.w400, height: 1.5,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: bodyFont, fontSize: 16, height: 1.6,
    color: GazetteColors.primaryText,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: bodyFont, fontSize: 14, height: 1.5,
    color: GazetteColors.primaryText,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: bodyFont, fontSize: 13, height: 1.5,
    color: GazetteColors.secondaryText,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: bodyFont, fontSize: 13,
    fontWeight: FontWeight.w800, letterSpacing: 1.6,
    color: GazetteColors.inverseText,
  );

  static const TextStyle metadata = TextStyle(
    fontFamily: metadataFont, fontSize: 10,
    letterSpacing: 1.4, color: GazetteColors.vintageSilver,
  );

  static const TextStyle issueLabel = TextStyle(
    fontFamily: metadataFont, fontSize: 10,
    letterSpacing: 2.4, fontWeight: FontWeight.w700,
    color: GazetteColors.agedGold,
  );

  static const TextStyle personalQuote = TextStyle(
    fontFamily: mastheadFont, fontSize: 20,
    fontStyle: FontStyle.italic, height: 1.45,
    color: GazetteColors.burgundy,
  );
}

const ThemeVariables blackVeilBridesTheme = ThemeVariables(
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
