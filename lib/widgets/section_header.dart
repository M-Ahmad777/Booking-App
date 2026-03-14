import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import 'grad_button.dart';

// =============================================================================
// VOYAGER — section_header.dart
// "Featured Stays  ···  See All →" row used on Home, Search, Bookings.
// =============================================================================

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.padding = const EdgeInsets.fromLTRB(
        kSpaceLG, kSpaceXL, kSpaceLG, 14),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: kHeadingMD),
          const Spacer(),
          if (actionLabel != null && onAction != null)
            TextLinkButton(
              label: actionLabel!,
              onTap: onAction!,
            ),
        ],
      ),
    );
  }
}

// ─── OVERLINE LABEL ───────────────────────────────────────────────────────────
// Tiny uppercase label — used above menu sections in profile

class OverlineLabel extends StatelessWidget {
  final String label;
  final EdgeInsetsGeometry? padding;

  const OverlineLabel({
    super.key,
    required this.label,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          const EdgeInsets.fromLTRB(kSpaceLG + 4, 0, kSpaceLG, 10),
      child: Text(label.toUpperCase(), style: kOverline),
    );
  }
}

// ─── INFO ROW ─────────────────────────────────────────────────────────────────
// Key–value row used in booking summary cards

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: kBodySM),
        Text(
          value,
          style: kTs(
            size: bold ? 15 : 13.5,
            color: valueColor ?? kText,
            weight: bold ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ─── DIVIDER ──────────────────────────────────────────────────────────────────

class VoyagerDivider extends StatelessWidget {
  final EdgeInsetsGeometry? margin;

  const VoyagerDivider({super.key, this.margin});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      height: 0.5,
      color: kBorder,
    );
  }
}

// ─── EMPTY STATE ──────────────────────────────────────────────────────────────

class EmptyState extends StatelessWidget {
  final String assetPath;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.assetPath,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              assetPath,
              width: 220,
              height: 180,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const SizedBox(height: 80),
            ),
            const SizedBox(height: 22),
            Text(title,
                style: kHeadingMD,
                textAlign: TextAlign.center),
            const SizedBox(height: 10),
            Text(subtitle,
                style: kBodyMD,
                textAlign: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 28),
              GradButton(
                label: actionLabel!,
                colors: const [kBlue, kTeal],
                onTap: onAction!,
                height: 50,
              ),
            ],
          ],
        ),
      ),
    );
  }
}