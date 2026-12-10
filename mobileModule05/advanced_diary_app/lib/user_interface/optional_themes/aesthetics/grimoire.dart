
import 'package:material_ui/material_ui.dart';
import '../../themes_variables.dart';


class AppColors {
  // BOTANICAL INK
  static const Color primaryColor = Color(0xFF29382D);
  static const Color darkAreas = Color(0xFF19271F);

  // AGED PARCHMENT
  static const Color mainLightlyBackground = Color(0xFFE9DFC9);
  static const Color paperSurface = Color(0xFFF5EBDD);
  static const Color warmAreas = Color(0xFFE4D1CB);

  // TEXT — DARK INK, NEVER PALE GREY
  static const Color mainText = Color(0xFF29251F);
  static const Color secondaryText = Color(0xFF62584D);
  static const Color inverseText = Color(0xFFF5EBDD);

  // OCCULT BOTANICAL ACCENTS
  static const Color emphasis = Color(0xFFA1844F);
  static const Color secondaryStates = Color(0xFF78866A);
  static const Color deepAccent = Color(0xFF713F49);
  static const Color divisors = Color(0xFFBBA99A);
}

class AppTypography {
  static const String _editorialFont = 'Cormorant Garamond';
  static const String _uiFont = 'Manrope';

  static const TextStyle displayTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 34,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
    height: 1.15,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryColor,
    height: 1.2,
  );

  static const TextStyle narrativeQuote = TextStyle(
    fontFamily: _editorialFont,
    fontSize: 20,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w500,
    color: AppColors.deepAccent,
    height: 1.35,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _uiFont,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.mainText,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.mainText,
    height: 1.45,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _uiFont,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  static const TextStyle captionMeta = TextStyle(
    fontFamily: _uiFont,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.secondaryText,
    letterSpacing: 0.4,
  );
}

const ThemeVariables grimoireTheme = ThemeVariables(
  // COLORS
  obsidian: AppColors.darkAreas,
  burgundy: AppColors.deepAccent,
  agedGold: AppColors.emphasis,
  vintageSilver: AppColors.secondaryStates,
  antiquePaper: AppColors.mainLightlyBackground,
  editorialWhite: AppColors.paperSurface,
  primaryText: AppColors.mainText,
  secondaryText: AppColors.secondaryText,
  inverseText: AppColors.inverseText,
  divider: AppColors.divisors,
  subtleSurface: AppColors.warmAreas,

  // TYPOGRAPHY
  masthead: AppTypography.displayTitle,
  headline: AppTypography.displayTitle,
  sectionTitle: AppTypography.sectionTitle,
  editorialDeck: AppTypography.narrativeQuote,
  bodyLarge: AppTypography.bodyLarge,
  bodyMedium: AppTypography.bodyMedium,
  bodySecondary: AppTypography.captionMeta,
  buttonLabel: AppTypography.buttonLabel,
  metadata: AppTypography.captionMeta,
  issueLabel: AppTypography.captionMeta,
  personalQuote: AppTypography.narrativeQuote,
);
