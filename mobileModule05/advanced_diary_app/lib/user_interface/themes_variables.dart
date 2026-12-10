
import 'package:material_ui/material_ui.dart';

class ThemeVariables {
  // COLORS
  final Color obsidian;
  final Color burgundy;
  final Color agedGold;
  final Color vintageSilver;
  final Color antiquePaper;
  final Color editorialWhite;
  final Color primaryText;
  final Color secondaryText;
  final Color inverseText;
  final Color divider;
  final Color subtleSurface;

  // TYPOGRAPHY
  final TextStyle masthead;
  final TextStyle headline;
  final TextStyle sectionTitle;
  final TextStyle editorialDeck;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySecondary;
  final TextStyle buttonLabel;
  final TextStyle metadata;
  final TextStyle issueLabel;
  final TextStyle personalQuote;

  // VISUAL IDENTITY
  final Brightness brightness;
  final double cardRadius;
  final double buttonRadius;
  final double inputRadius;
  final double cardElevation;
  final bool uppercaseButtons;
  final bool uppercaseNavigation;

  const ThemeVariables({
    required this.obsidian,
    required this.burgundy,
    required this.agedGold,
    required this.vintageSilver,
    required this.antiquePaper,
    required this.editorialWhite,
    required this.primaryText,
    required this.secondaryText,
    required this.inverseText,
    required this.divider,
    required this.subtleSurface,
    required this.masthead,
    required this.headline,
    required this.sectionTitle,
    required this.editorialDeck,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySecondary,
    required this.buttonLabel,
    required this.metadata,
    required this.issueLabel,
    required this.personalQuote,

    // Defaults preserve compatibility with existing themes.
    this.brightness = Brightness.light,
    this.cardRadius = 12,
    this.buttonRadius = 10,
    this.inputRadius = 8,
    this.cardElevation = 1,
    this.uppercaseButtons = false,
    this.uppercaseNavigation = false,
  });
}
