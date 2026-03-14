import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';

// =============================================================================
// VOYAGER — rating_chip.dart
// Star rating display in three sizes.
//   SmallRatingChip  — used on hotel cards (compact ⭐ 4.9 · 2.8k)
//   LargeRatingChip  — used on hotel detail hero (glass overlay)
//   RatingRow        — full row with review count text
// =============================================================================

class SmallRatingChip extends StatelessWidget {
  final double rating;
  final int reviews;

  const SmallRatingChip({
    super.key,
    required this.rating,
    required this.reviews,
  });

  String get _reviewShort {
    if (reviews >= 1000) {
      return '${(reviews / 1000).toStringAsFixed(1)}k';
    }
    return reviews.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('⭐', style: TextStyle(fontSize: 11)),
        const SizedBox(width: 3),
        Text(
          rating.toStringAsFixed(1),
          style: kTs(size: 12, color: kGold, weight: FontWeight.w700),
        ),
        const SizedBox(width: 3),
        Text(
          '($_reviewShort)',
          style: kTs(size: 10.5, color: kTextDim),
        ),
      ],
    );
  }
}

// ─── LARGE (glass card on hero) ───────────────────────────────────────────────

class LargeRatingChip extends StatelessWidget {
  final double rating;
  final int reviews;

  const LargeRatingChip({
    super.key,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    final reviewText = reviews >= 1000
        ? '${(reviews / 1000).toStringAsFixed(1)}k reviews'
        : '$reviews reviews';

    return ClipRRect(
      borderRadius: kBRsm,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        color: kGlassDark,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('⭐', style: TextStyle(fontSize: 14)),
            const SizedBox(width: 5),
            Text(
              rating.toStringAsFixed(1),
              style: kTs(size: 15, color: kGold, weight: FontWeight.w800),
            ),
            const SizedBox(width: 5),
            Text(
              '· $reviewText',
              style: kTs(size: 13, color: kText.withOpacity(0.75)),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── STAR ROW (5 stars filled/half/empty) ─────────────────────────────────────

class StarRow extends StatelessWidget {
  final double rating;
  final double size;

  const StarRow({
    super.key,
    required this.rating,
    this.size = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled  = i < rating.floor();
        final partial = !filled && i < rating;
        return Icon(
          filled
              ? CupertinoIcons.star_fill
              : partial
              ? CupertinoIcons.star_lefthalf_fill
              : CupertinoIcons.star,
          color: filled || partial ? kGold : kTextDim,
          size: size,
        );
      }),
    );
  }
}