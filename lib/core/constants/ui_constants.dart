import 'package:flutter/material.dart';

class UIConstants {
  // Border radius
  static const double borderRadiusXSmall = 4.0;
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXLarge = 20.0;
  static const double borderRadiusXXLarge = 24.0;

  // Spacing
  static const double spacingXXSmall = 2.0;
  static const double spacingXSmall = 4.0;
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 12.0;
  static const double spacingMediumLarge = 16.0;
  static const double spacingLarge = 20.0;
  static const double spacingXLarge = 24.0;
  static const double spacingXXLarge = 32.0;
  static const double spacingXXXLarge = 48.0;

  // Padding
  static const EdgeInsets paddingXSmall = EdgeInsets.all(4.0);
  static const EdgeInsets paddingSmall = EdgeInsets.all(8.0);
  static const EdgeInsets paddingMedium = EdgeInsets.all(12.0);
  static const EdgeInsets paddingMediumLarge = EdgeInsets.all(16.0);
  static const EdgeInsets paddingLarge = EdgeInsets.all(20.0);
  static const EdgeInsets paddingXLarge = EdgeInsets.all(24.0);

  static const EdgeInsets paddingHorizontalSmall = EdgeInsets.symmetric(
    horizontal: 8.0,
  );
  static const EdgeInsets paddingHorizontalMedium = EdgeInsets.symmetric(
    horizontal: 12.0,
  );
  static const EdgeInsets paddingHorizontalLarge = EdgeInsets.symmetric(
    horizontal: 16.0,
  );
  static const EdgeInsets paddingHorizontalXLarge = EdgeInsets.symmetric(
    horizontal: 24.0,
  );

  static const EdgeInsets paddingVerticalSmall = EdgeInsets.symmetric(
    vertical: 8.0,
  );
  static const EdgeInsets paddingVerticalMedium = EdgeInsets.symmetric(
    vertical: 12.0,
  );
  static const EdgeInsets paddingVerticalLarge = EdgeInsets.symmetric(
    vertical: 16.0,
  );
  static const EdgeInsets paddingVerticalXLarge = EdgeInsets.symmetric(
    vertical: 24.0,
  );

  // Card padding
  static const EdgeInsets cardPadding = EdgeInsets.all(16.0);
  static const EdgeInsets cardMargin = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 8.0,
  );

  // Icon sizes
  static const double iconSizeXSmall = 12.0;
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 20.0;
  static const double iconSizeLarge = 24.0;
  static const double iconSizeXLarge = 32.0;
  static const double iconSizeXXLarge = 48.0;

  // Flag/Avatar sizes
  static const double flagSizeSmall = 20.0;
  static const double flagSizeMedium = 24.0;
  static const double flagSizeLarge = 32.0;
  static const double flagSizeXLarge = 40.0;

  // Player image sizes
  static const double playerImageSmall = 32.0;
  static const double playerImageMedium = 48.0;
  static const double playerImageLarge = 64.0;

  // AppBar
  static const double appBarExpandedHeight = 240.0;
  static const double appBarToolbarHeight = 56.0;
  static const double appBarTitleFontSize = 20.0;
  static const double appBarCollapsedTitleFontSize = 20.0;
  static const double appBarExpandedTitleFontSize = 24.0;

  // Tab bar
  static const double tabBarHeight = 48.0;
  static const double tabBarPadding = 8.0;
  static const double tabFontSize = 16.0;

  // Date selector
  static const double dateSelectorHeight = 80.0;
  static const double dateSelectorItemWidth = 60.0;
  static const double dateSelectorFontSize = 14.0;

  // Match card
  static const double matchCardMinHeight = 120.0;
  static const double matchCardPadding = 16.0;
  static const double matchCardBorderRadius = 24.0;
  static const double matchCardElevation = 2.0;

  // VS text
  static const double vsTextSize = 14.0;
  static const FontWeight vsTextWeight = FontWeight.w600;

  // Score text
  static const double scoreTextSize = 16.0;
  static const FontWeight scoreTextWeight = FontWeight.bold;

  // Team name text
  static const double teamNameTextSize = 15.0;
  static const FontWeight teamNameTextWeight = FontWeight.w500;

  // Countdown/Timer text
  static const double countdownTextSize = 12.0;
  static const FontWeight countdownTextWeight = FontWeight.w600;

  // Odds container
  static const double oddsContainerPadding = 8.0;
  static const double oddsContainerBorderRadius = 8.0;
  static const double oddsTextSize = 14.0;
  static const FontWeight oddsTextWeight = FontWeight.w600;

  // Live indicator
  static const double liveIndicatorSize = 8.0;
  static const double liveIndicatorPadding = 4.0;

  // Divider
  static const double dividerThickness = 1.0;
  static const double dividerHeight = 1.0;

  // Section header
  static const double sectionHeaderFontSize = 18.0;
  static const FontWeight sectionHeaderFontWeight = FontWeight.bold;
  static const EdgeInsets sectionHeaderPadding = EdgeInsets.fromLTRB(
    16,
    20,
    16,
    12,
  );

  // List item
  static const double listItemMinHeight = 72.0;
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 12,
  );

  // Player ranking item
  static const double rankingNumberSize = 24.0;
  static const double rankingPlayerNameSize = 16.0;
  static const double rankingScoreSize = 20.0;
  static const FontWeight rankingScoreWeight = FontWeight.bold;

  // Bottom sheet
  static const double bottomSheetBorderRadius = 20.0;
  static const EdgeInsets bottomSheetPadding = EdgeInsets.all(24.0);

  // Animation durations
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationLong = Duration(milliseconds: 500);

  // Opacity values
  static const double opacityDisabled = 0.5;
  static const double opacityLight = 0.7;
  static const double opacityMedium = 0.8;
  static const double opacityFull = 1.0;

  // Elevation
  static const double elevationNone = 0.0;
  static const double elevationLow = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationHigh = 8.0;

  // Border width
  static const double borderWidthThin = 1.0;
  static const double borderWidthMedium = 2.0;
  static const double borderWidthThick = 3.0;

  // Team selection circle
  static const double teamCircleSize = 64.0;
  static const double teamCircleBorderWidth = 2.0;

  // My bets section
  static const double betIconSize = 48.0;
  static const double betTextSize = 16.0;

  // Group badge
  static const double groupBadgePadding = 6.0;
  static const double groupBadgeBorderRadius = 6.0;
  static const double groupBadgeFontSize = 11.0;

  // Lock icon
  static const double lockIconSize = 20.0;

  // Notification badge
  static const double notificationBadgeSize = 8.0;
}
