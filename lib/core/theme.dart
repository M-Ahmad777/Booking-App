import 'package:pixel_snap/cupertino.dart';

// =============================================================================
// VOYAGER — theme.dart
// Single source of truth for every color, gradient, shadow, text style,
// border radius and spacing constant used across the entire app.
// Import this file in every screen, widget and animation file.
// =============================================================================

// ─── COLORS ──────────────────────────────────────────────────────────────────

const Color kBg         = Color(0xFF070B1E); // deepest background
const Color kSurface    = Color(0xFF0F1429); // tab bar, sheets
const Color kCard       = Color(0xFF171C38); // card background
const Color kCardHigh   = Color(0xFF1E2448); // elevated card / hover
const Color kBorder     = Color(0xFF252C52); // dividers, card borders
const Color kBorderSoft = Color(0xFF1C2240); // subtle dividers

const Color kBlue    = Color(0xFF4F8EF7); // primary action
const Color kBlueDim = Color(0xFF3A6FCC); // pressed state
const Color kTeal    = Color(0xFF00D4C8); // secondary accent
const Color kCoral   = Color(0xFFFF6B6B); // destructive / hot
const Color kGold    = Color(0xFFFFD166); // ratings / loyalty
const Color kPurple  = Color(0xFF9B8EF7); // tours / aurora
const Color kPink    = Color(0xFFFF6B9D); // sakura / favorites
const Color kGreen   = Color(0xFF00C896); // success / completed
const Color kOrange  = Color(0xFFFFAA40); // desert / warnings

const Color kText    = Color(0xFFEEF1FF); // primary text
const Color kTextMid = Color(0xFF8A96C4); // secondary text
const Color kTextDim = Color(0xFF454E7A); // placeholder / disabled

// ─── GRADIENTS ───────────────────────────────────────────────────────────────

const LinearGradient kPrimaryGrad = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [kBlue, kTeal],
);

const LinearGradient kBgGrad = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [kBg, Color(0xFF0F1429)],
);

const LinearGradient kCoralGrad = LinearGradient(
  colors: [Color(0xFFFF6B6B), Color(0xFFFF9A5C)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient kPurpleGrad = LinearGradient(
  colors: [Color(0xFF9B8EF7), Color(0xFFFF6B9D)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient kGoldGrad = LinearGradient(
  colors: [Color(0xFFFFD166), Color(0xFFFFAA40)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// Per-hotel gradient palettes — index matches kHotels in constants.dart
final List<List<Color>> kHotelGradients = [
  [const Color(0xFF0D2B6B), const Color(0xFF1A5AC8), kBlue],    // Santorini
  [const Color(0xFF5A0A35), const Color(0xFFB03070), kPink],    // Kyoto
  [const Color(0xFF004D3A), const Color(0xFF008060), kGreen],   // Amalfi
  [const Color(0xFF5A2D00), const Color(0xFFB56010), kOrange],  // Sahara
  [const Color(0xFF1A0A6B), const Color(0xFF5040C0), kPurple],  // Norway
  [const Color(0xFF003D77), const Color(0xFF0077CC), kTeal],    // Maldives
];

// ─── GLASS OVERLAY ───────────────────────────────────────────────────────────

const Color kGlassFill   = Color(0x18FFFFFF);
const Color kGlassBorder = Color(0x22FFFFFF);
const Color kGlassDark   = Color(0x44000000);

// ─── SHADOWS ─────────────────────────────────────────────────────────────────

List<BoxShadow> kElevatedShadow(Color accent) => [
  BoxShadow(
    color: accent.withOpacity(0.35),
    blurRadius: 24,
    offset: const Offset(0, 10),
  ),
];

List<BoxShadow> kCardShadow = [
  BoxShadow(
    color: const Color(0xFF000000).withOpacity(0.28),
    blurRadius: 16,
    offset: const Offset(0, 6),
  ),
];

List<BoxShadow> kBtnShadow(Color color) => [
  BoxShadow(
    color: color.withOpacity(0.40),
    blurRadius: 22,
    offset: const Offset(0, 9),
  ),
];

// ─── BORDER RADII ────────────────────────────────────────────────────────────

const double kRadiusXS  = 8.0;
const double kRadiusSM  = 12.0;
const double kRadiusMD  = 16.0;
const double kRadiusLG  = 20.0;
const double kRadiusXL  = 24.0;
const double kRadiusXXL = 30.0;

const BorderRadius kBRxs  = BorderRadius.all(Radius.circular(kRadiusXS));
const BorderRadius kBRsm  = BorderRadius.all(Radius.circular(kRadiusSM));
const BorderRadius kBRmd  = BorderRadius.all(Radius.circular(kRadiusMD));
const BorderRadius kBRlg  = BorderRadius.all(Radius.circular(kRadiusLG));
const BorderRadius kBRxl  = BorderRadius.all(Radius.circular(kRadiusXL));
const BorderRadius kBRxxl = BorderRadius.all(Radius.circular(kRadiusXXL));

// ─── SPACING ─────────────────────────────────────────────────────────────────

const double kSpaceXS  = 4.0;
const double kSpaceSM  = 8.0;
const double kSpaceMD  = 16.0;
const double kSpaceLG  = 24.0;
const double kSpaceXL  = 32.0;
const double kSpaceXXL = 48.0;

const EdgeInsets kPagePad  = EdgeInsets.symmetric(horizontal: kSpaceLG);
const EdgeInsets kCardPad  = EdgeInsets.all(kSpaceMD);
const EdgeInsets kChipPad  = EdgeInsets.symmetric(horizontal: 13, vertical: 7);
const EdgeInsets kBtnPad   = EdgeInsets.symmetric(horizontal: kSpaceLG, vertical: 16);

// ─── TEXT STYLES ─────────────────────────────────────────────────────────────

// Base helper — use the named constructors below for consistency
TextStyle kTs({
  double size = 15,
  FontWeight weight = FontWeight.w400,
  Color color = kText,
  double spacing = 0,
  double height = 1.0,
  TextDecoration decoration = TextDecoration.none,
}) =>
    TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: spacing,
      height: height,
      decoration: decoration,
    );

// Display — hero titles on splash / onboarding
final TextStyle kDisplayXL = kTs(size: 42, weight: FontWeight.w900, height: 1.1);
final TextStyle kDisplayLG = kTs(size: 34, weight: FontWeight.w900, height: 1.15);
final TextStyle kDisplayMD = kTs(size: 28, weight: FontWeight.w900, height: 1.2);

// Headings
final TextStyle kHeadingXL = kTs(size: 24, weight: FontWeight.w800);
final TextStyle kHeadingLG = kTs(size: 20, weight: FontWeight.w800);
final TextStyle kHeadingMD = kTs(size: 17, weight: FontWeight.w700);
final TextStyle kHeadingSM = kTs(size: 15, weight: FontWeight.w700);

// Body
final TextStyle kBodyLG  = kTs(size: 16, height: 1.65);
final TextStyle kBodyMD  = kTs(size: 14.5, height: 1.70, color: kTextMid);
final TextStyle kBodySM  = kTs(size: 13, color: kTextMid);

// Labels
final TextStyle kLabelLG = kTs(size: 13.5, weight: FontWeight.w600);
final TextStyle kLabelMD = kTs(size: 12,   weight: FontWeight.w600);
final TextStyle kLabelSM = kTs(size: 10.5, weight: FontWeight.w600, spacing: 0.3);

// Caption
final TextStyle kCaption    = kTs(size: 11, color: kTextDim);
final TextStyle kCaptionMid = kTs(size: 11, color: kTextMid);

// Price
final TextStyle kPriceLG = kTs(size: 24, weight: FontWeight.w900, color: kBlue);
final TextStyle kPriceMD = kTs(size: 17, weight: FontWeight.w800, color: kBlue);
final TextStyle kPriceSM = kTs(size: 13, weight: FontWeight.w800, color: kBlue);

// Overline — section labels in CAPS
final TextStyle kOverline = kTs(
  size: 10.5,
  weight: FontWeight.w700,
  color: kTextDim,
  spacing: 1.4,
);

// Tab bar label
final TextStyle kTabLabel = kTs(size: 10, weight: FontWeight.w600);

// Button
final TextStyle kBtnLabel = kTs(size: 16.5, weight: FontWeight.w800, spacing: 0.2);

// ─── CUPERTINO THEME DATA ─────────────────────────────────────────────────────

const CupertinoThemeData kAppTheme = CupertinoThemeData(
  brightness: Brightness.dark,
  primaryColor: kBlue,
  scaffoldBackgroundColor: kBg,
  barBackgroundColor: kSurface,
  textTheme: CupertinoTextThemeData(
    primaryColor: kText,
    textStyle: TextStyle(
      color: kText,
      fontSize: 15,
      fontWeight: FontWeight.w400,
      decoration: TextDecoration.none,
    ),
    navLargeTitleTextStyle: TextStyle(
      color: kText,
      fontSize: 34,
      fontWeight: FontWeight.w800,
      decoration: TextDecoration.none,
    ),
    navTitleTextStyle: TextStyle(
      color: kText,
      fontSize: 17,
      fontWeight: FontWeight.w700,
      decoration: TextDecoration.none,
    ),
    tabLabelTextStyle: TextStyle(
      color: kTextDim,
      fontSize: 10,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.none,
    ),
  ),
);

// ─── DECORATION HELPERS ───────────────────────────────────────────────────────

BoxDecoration kCardDecoration({
  Color? color,
  BorderRadius? radius,
  Border? border,
  List<BoxShadow>? shadows,
  Gradient? gradient,
}) =>
    BoxDecoration(
      color: color ?? kCard,
      borderRadius: radius ?? kBRlg,
      border: border ?? Border.all(color: kBorder, width: 0.8),
      boxShadow: shadows,
      gradient: gradient,
    );

BoxDecoration kGlassDecoration({
  BorderRadius? radius,
  Color? tint,
}) =>
    BoxDecoration(
      color: tint ?? kGlassFill,
      borderRadius: radius ?? kBRmd,
      border: Border.all(color: kGlassBorder, width: 0.8),
    );

BoxDecoration kGradientDecoration({
  required List<Color> colors,
  BorderRadius? radius,
  AlignmentGeometry begin = Alignment.topLeft,
  AlignmentGeometry end = Alignment.bottomRight,
}) =>
    BoxDecoration(
      gradient: LinearGradient(colors: colors, begin: begin, end: end),
      borderRadius: radius ?? kBRlg,
    );