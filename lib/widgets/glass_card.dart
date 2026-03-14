import 'dart:ui';
import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';

// =============================================================================
// VOYAGER — glass_card.dart
// Reusable frosted-glass container. Used for nav buttons, chips,
// overlays, modal sheets and any element needing a glass-blur effect.
// =============================================================================

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? radius;
  final Color? tint;
  final double blur;
  final Border? border;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.radius,
    this.tint,
    this.blur = 14,
    this.border,
    this.width,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final br = radius ?? kBRmd;
    Widget card = ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          width: width,
          height: height,
          padding: padding,
          decoration: BoxDecoration(
            color: tint ?? kGlassFill,
            borderRadius: br,
            border: border ?? Border.all(color: kGlassBorder, width: 0.8),
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}

// ─── DARK GLASS ───────────────────────────────────────────────────────────────
// Darker tint — used on hero image overlays (rating chip on hotel header)

class DarkGlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? radius;

  const DarkGlassCard({
    super.key,
    required this.child,
    this.padding,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      tint: kGlassDark,
      blur: 18,
      padding: padding,
      radius: radius,
      border: Border.all(color: const Color(0x18FFFFFF), width: 0.6),
      child: child,
    );
  }
}

// ─── GLASS NAV BUTTON ─────────────────────────────────────────────────────────
// The circular back/share/heart buttons floating on hero images

class GlassNavBtn extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final double size;

  const GlassNavBtn({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.size = 44,
  });

  @override
  State<GlassNavBtn> createState() => _GlassNavBtnState();
}

class _GlassNavBtnState extends State<GlassNavBtn>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween(begin: 1.0, end: 0.88)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: GlassCard(
          tint: kGlassDark,
          blur: 16,
          radius: BorderRadius.circular(widget.size * 0.34),
          width: widget.size,
          height: widget.size,
          child: Icon(
            widget.icon,
            color: widget.iconColor ?? kText,
            size: widget.size * 0.40,
          ),
        ),
      ),
    );
  }
}

// ─── GLASS CHIP ───────────────────────────────────────────────────────────────
// Small floating info chip (used on onboarding slides and hotel hero)

class GlassChip extends StatelessWidget {
  final String label;
  final Color? accentColor;

  const GlassChip({super.key, required this.label, this.accentColor});

  @override
  Widget build(BuildContext context) {
    final c = accentColor ?? kBlue;
    return ClipRRect(
      borderRadius: kBRsm,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: c.withOpacity(0.18),
            borderRadius: kBRsm,
            border: Border.all(color: c.withOpacity(0.35), width: 0.8),
          ),
          child: Text(
            label,
            style: kTs(size: 12, weight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}