import 'dart:ui';

class TColor {
  // Primary colors - Gold/Solar theme
  static Color get primary => const Color(0xffbb9f04);
  static Color get primaryAccent => const Color(0xffFFD700);
  static Color get success => const Color(0xfff5e58d);
  static Color get warning => const Color(0xffffbb55);

  // White & Text colors
  static Color get white => const Color(0xffffffff);
  static Color get text => const Color(0xff111111);
  static Color get textDark => const Color(0xff111111);
  static Color get muted => const Color(0xff666666);

  // UI Light theme colors
  static Color get uiPrimary => const Color(0xffffffff);
  static Color get uiSecondary => const Color(0xfff5f5f5);
  static Color get uiVariant => const Color(0xffe0e0e0);

  // Keep existing for compatibility
  static Color get btnHigh => const Color(0xffF9FBFF);
  static Color get headline => const Color(0xff202124);
  static Color get primaryText => const Color(0xff111111);
  static Color get secondaryText => const Color(0xff666666);
  static Color get textfield => const Color(0xfff5f5f5);
  static Color get placeholder => const Color(0xff999999);
}
