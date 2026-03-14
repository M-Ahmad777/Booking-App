import 'package:pixel_snap/cupertino.dart';
import 'theme.dart';

// =============================================================================
// VOYAGER — extensions.dart
// Dart & Flutter extension methods used across every screen and widget.
// =============================================================================

// ─── BUILDCONTEXT ─────────────────────────────────────────────────────────────

extension CtxX on BuildContext {
  double get screenWidth  => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  EdgeInsets get padding  => MediaQuery.of(this).padding;
  double get topPad       => MediaQuery.of(this).padding.top;
  double get bottomPad    => MediaQuery.of(this).padding.bottom;
  bool get isSmallPhone   => screenWidth < 375;
  bool get isLargePhone   => screenWidth >= 414;

  void pop() => Navigator.of(this).pop();

  Future<T?> push<T>(Widget screen) => Navigator.of(this).push<T>(
    CupertinoPageRoute(builder: (_) => screen),
  );

  Future<T?> pushReplacement<T>(Widget screen) =>
      Navigator.of(this).pushReplacement<T, T>(
        CupertinoPageRoute(builder: (_) => screen),
      );
}

// ─── DOUBLE ──────────────────────────────────────────────────────────────────

extension DoubleX on double {
  // "$380"
  String toCurrencyInt() => '\$${toInt()}';
  // "$380.00"
  String toCurrencyFull() => '\$${toStringAsFixed(2)}';
  // Clamps to positive
  double get positive => clamp(0, double.infinity).toDouble();
}

// ─── INT ─────────────────────────────────────────────────────────────────────

extension IntX on int {
  String get withComma {
    if (this < 1000) return toString();
    final s = toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if ((s.length - i) % 3 == 0 && i != 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  String get nightsLabel => this == 1 ? '1 night' : '$this nights';
  String get guestsLabel => this == 1 ? '1 guest' : '$this guests';
}

// ─── STRING ──────────────────────────────────────────────────────────────────

extension StringX on String {
  String get capitalize =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';

  String get titleCase => split(' ').map((w) => w.capitalize).join(' ');

  bool containsIgnoreCase(String other) =>
      toLowerCase().contains(other.toLowerCase());
}

// ─── DATETIME ────────────────────────────────────────────────────────────────

extension DateTimeX on DateTime {
  static const _months = [
    '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  // "Dec 15, 2024"
  String get display => '${_months[month]} $day, $year';

  // "Dec 15"
  String get shortDisplay => '${_months[month]} $day';

  // "Mon, Dec 15"
  String get fullDisplay {
    const days = ['', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[weekday]}, ${_months[month]} $day';
  }

  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}

// ─── COLOR ────────────────────────────────────────────────────────────────────

extension ColorX on Color {
  // Returns a lighter version by blending with white
  Color lighten([double amount = 0.15]) {
    assert(amount >= 0 && amount <= 1);
    return Color.lerp(this, const Color(0xFFFFFFFF), amount)!;
  }

  // Returns a darker version by blending with black
  Color darken([double amount = 0.15]) {
    assert(amount >= 0 && amount <= 1);
    return Color.lerp(this, const Color(0xFF000000), amount)!;
  }

  // Returns the color with the given opacity
  Color o(double opacity) => withOpacity(opacity);

  // Card tint — very faint version of the color
  Color get cardTint => withOpacity(0.10);

  // Border tint
  Color get borderTint => withOpacity(0.25);

  // Shadow tint
  Color get shadowTint => withOpacity(0.35);

  // Text-on-dark variant (slightly lighter)
  Color get onDark => lighten(0.1);
}

// ─── EDGEINSETS ───────────────────────────────────────────────────────────────

extension EdgeInsetsX on EdgeInsets {
  EdgeInsets addBottom(double v) => copyWith(bottom: bottom + v);
  EdgeInsets addTop(double v)    => copyWith(top: top + v);
}

// ─── WIDGET HELPERS ───────────────────────────────────────────────────────────

extension WidgetX on Widget {
  Widget padH(double v) => Padding(
      padding: EdgeInsets.symmetric(horizontal: v), child: this);
  Widget padV(double v) => Padding(
      padding: EdgeInsets.symmetric(vertical: v), child: this);
  Widget pad(EdgeInsetsGeometry p) => Padding(padding: p, child: this);
  Widget center() => Center(child: this);
  Widget expand() => Expanded(child: this);
  Widget opacity(double v) => Opacity(opacity: v, child: this);
  Widget clip(BorderRadius r) =>
      ClipRRect(borderRadius: r, child: this);
}

// ─── GRADIENT SHADER MASK ─────────────────────────────────────────────────────

extension GradientTextX on Text {
  /// Applies a gradient shader to text — e.g. ShaderMask on logo titles
  Widget withGradient(Gradient gradient) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: this,
    );
  }
}

// ─── SLIVER HELPERS ──────────────────────────────────────────────────────────

extension SliverX on Widget {
  Widget toSliver() => SliverToBoxAdapter(child: this);
}

// ─── BOOKING STATUS ──────────────────────────────────────────────────────────
// Keep import-free — importing constants here would create a cycle.
// Instead, define the display helpers directly.

String bookingStatusLabel(int statusIndex) {
  switch (statusIndex) {
    case 0: return 'Upcoming';
    case 1: return 'Completed';
    case 2: return 'Cancelled';
    default: return 'Unknown';
  }
}

Color bookingStatusColor(int statusIndex) {
  switch (statusIndex) {
    case 0: return kBlue;
    case 1: return kGreen;
    case 2: return kCoral;
    default: return kTextDim;
  }
}

Color bookingStatusBg(int statusIndex) {
  switch (statusIndex) {
    case 0: return kBlue.withOpacity(0.14);
    case 1: return kGreen.withOpacity(0.12);
    case 2: return kCoral.withOpacity(0.12);
    default: return kTextDim.withOpacity(0.1);
  }
}