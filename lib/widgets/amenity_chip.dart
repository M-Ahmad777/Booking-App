import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';

// =============================================================================
// VOYAGER — amenity_chip.dart
// Tinted pill chips for amenity tags (Pool, Spa, WiFi…).
// Color comes from the hotel's accent color.
// =============================================================================

class AmenityChip extends StatelessWidget {
  final String label;
  final Color accentColor;
  final bool large;

  const AmenityChip({
    super.key,
    required this.label,
    required this.accentColor,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: large
          ? const EdgeInsets.symmetric(horizontal: 13, vertical: 7)
          : const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.10),
        borderRadius: kBRxs,
        border: Border.all(
          color: accentColor.withOpacity(0.22),
          width: 0.8,
        ),
      ),
      child: Text(
        label,
        style: kTs(
          size: large ? 12.5 : 11,
          color: accentColor,
          weight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ─── WRAP ROW ─────────────────────────────────────────────────────────────────
// Wrapping row of amenity chips — used on detail screen

class AmenityWrap extends StatelessWidget {
  final List<String> amenities;
  final Color accentColor;
  final bool large;
  final int? maxItems;

  const AmenityWrap({
    super.key,
    required this.amenities,
    required this.accentColor,
    this.large = false,
    this.maxItems,
  });

  @override
  Widget build(BuildContext context) {
    final items = maxItems != null
        ? amenities.take(maxItems!).toList()
        : amenities;

    return Wrap(
      spacing: large ? 9 : 8,
      runSpacing: large ? 9 : 6,
      children: items
          .map((a) => AmenityChip(
        label: a,
        accentColor: accentColor,
        large: large,
      ))
          .toList(),
    );
  }
}