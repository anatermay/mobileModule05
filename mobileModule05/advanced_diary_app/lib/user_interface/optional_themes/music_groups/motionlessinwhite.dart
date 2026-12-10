
import 'package:material_ui/material_ui.dart';
import '../../themes_variables.dart';


class GazetteColors {
  static const obsidian = Color(0xFF08080B);
  static const burgundy = Color(0xFFB51236);
  static const agedGold = Color(0xFF8F929C);
  static const vintageSilver = Color(0xFFD7D9E1);
  static const antiquePaper = Color(0xFF24242B);
  static const editorialWhite = Color(0xFFF4F4F7);
  static const primaryText = Color(0xFF191920);
  static const secondaryText = Color(0xFFA0A0AC);
  static const inverseText = Color(0xFFF7F7FA);
  static const divider = Color(0xFF55545E);
  static const subtleSurface = Color(0xFF17171E);
}

class GazetteTypography {
  static const String mastheadFont = 'Cinzel';
  static const String bodyFont = 'Manrope';
  static const String metadataFont = 'IBM Plex Mono';

  static const TextStyle masthead = TextStyle(
    fontFamily: mastheadFont, fontSize: 36,
    fontWeight: FontWeight.w700, letterSpacing: 2.2,
    color: GazetteColors.editorialWhite,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: mastheadFont, fontSize: 27,
    fontWeight: FontWeight.w700, height: 1.2,
    color: GazetteColors.primaryText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: mastheadFont, fontSize: 20,
    fontWeight: FontWeight.w700, letterSpacing: 1.2,
    color: GazetteColors.burgundy,
  );

  static const TextStyle editorialDeck = TextStyle(
    fontFamily: bodyFont, fontSize: 16, height: 1.5,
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
    fontWeight: FontWeight.w800, letterSpacing: 1.5,
    color: GazetteColors.inverseText,
  );

  static const TextStyle metadata = TextStyle(
    fontFamily: metadataFont, fontSize: 10,
    letterSpacing: 1.4, color: GazetteColors.vintageSilver,
  );

  static const TextStyle issueLabel = TextStyle(
    fontFamily: metadataFont, fontSize: 10,
    letterSpacing: 2.2, fontWeight: FontWeight.w700,
    color: GazetteColors.agedGold,
  );

  static const TextStyle personalQuote = TextStyle(
    fontFamily: mastheadFont, fontSize: 20,
    fontStyle: FontStyle.italic, height: 1.5,
    color: GazetteColors.burgundy,
  );
}

const ThemeVariables motionlessTheme = ThemeVariables(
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
