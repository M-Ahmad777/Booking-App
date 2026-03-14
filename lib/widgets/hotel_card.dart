import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../models/hotel_model.dart' as models; // <-- prefix added
import 'rating_chip.dart';

// =============================================================================
// VOYAGER — hotel_card.dart
// Two variants:
//   HotelFeaturedCard  — horizontal scroll card (192×228) on home screen
//   HotelListCard      — full-width list row on home + search screens
// Both tap → hotel detail screen via the provided onTap callback.
// =============================================================================

// ─── FEATURED CARD (horizontal scroll) ───────────────────────────────────────

class HotelFeaturedCard extends StatefulWidget {
  final models.HotelModel hotel; // <-- updated
  final VoidCallback onTap;

  const HotelFeaturedCard({
    super.key,
    required this.hotel,
    required this.onTap,
  });

  @override
  State<HotelFeaturedCard> createState() => _HotelFeaturedCardState();
}

class _HotelFeaturedCardState extends State<HotelFeaturedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween(begin: 1.0, end: 0.96)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.hotel;
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: kFeaturedCardW,
          height: kFeaturedCardH,
          margin: const EdgeInsets.only(right: 14),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: kBRlg,
            border: Border.all(color: kBorder, width: 0.8),
            boxShadow: kCardShadow,
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 132,
                child: Stack(fit: StackFit.expand, children: [
                  _HotelImageOrGradient(hotel: h, height: 132),
                  Positioned(
                    top: 10, right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xCC070B1E),
                        borderRadius: kBRxs,
                        border: Border.all(color: h.accent.withOpacity(0.3)),
                      ),
                      child: Text(
                        h.priceLabel,
                        style: kTs(
                            size: 12,
                            color: h.accent,
                            weight: FontWeight.w800),
                      ),
                    ),
                  ),
                ]),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        h.name,
                        style: kTs(size: 13.5, weight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(children: [
                        Icon(CupertinoIcons.location_fill,
                            size: 9.5, color: kTextDim),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            h.fullLocation,
                            style: kCaption,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ]),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SmallRatingChip(
                              rating: h.rating,
                              reviews: h.reviewCount),
                          Text(
                            '/night',
                            style: kCaption,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── LIST CARD (full-width row) ───────────────────────────────────────────────

class HotelListCard extends StatefulWidget {
  final models.HotelModel hotel; // <-- updated
  final VoidCallback onTap;

  const HotelListCard({
    super.key,
    required this.hotel,
    required this.onTap,
  });

  @override
  State<HotelListCard> createState() => _HotelListCardState();
}

class _HotelListCardState extends State<HotelListCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween(begin: 1.0, end: 0.975)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.hotel;
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          margin: const EdgeInsets.fromLTRB(kSpaceLG, 0, kSpaceLG, 14),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: kBRlg,
            border: Border.all(color: kBorder, width: 0.8),
          ),
          clipBehavior: Clip.hardEdge,
          child: Row(children: [
            SizedBox(
              width: kListCardH,
              height: kListCardH,
              child: _HotelImageOrGradient(hotel: h, height: kListCardH),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(h.name,
                        style: kTs(size: 14.5, weight: FontWeight.w700),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(children: [
                      Icon(CupertinoIcons.location_fill,
                          size: 10, color: kTextDim),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          h.fullLocation,
                          style: kBodySM,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ]),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SmallRatingChip(
                            rating: h.rating,
                            reviews: h.reviewCount),
                        RichText(
                          text: TextSpan(children: [
                            TextSpan(
                              text: h.priceLabel,
                              style: kTs(
                                  size: 17,
                                  weight: FontWeight.w800,
                                  color: h.accent)
                                  .copyWith(decoration: TextDecoration.none),
                            ),
                            TextSpan(
                              text: '/n',
                              style: kTs(size: 11, color: kTextDim)
                                  .copyWith(decoration: TextDecoration.none),
                            ),
                          ]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(CupertinoIcons.chevron_right,
                  color: kTextDim, size: 13),
            ),
          ]),
        ),
      ),
    );
  }
}

// ─── SEARCH RESULT CARD (tall, image top) ────────────────────────────────────

class HotelSearchCard extends StatefulWidget {
  final models.HotelModel hotel; // <-- updated
  final VoidCallback onTap;

  const HotelSearchCard({
    super.key,
    required this.hotel,
    required this.onTap,
  });

  @override
  State<HotelSearchCard> createState() => _HotelSearchCardState();
}

class _HotelSearchCardState extends State<HotelSearchCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.hotel;
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: kBRlg,
            border: Border.all(color: kBorder, width: 0.8),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 160,
                child: Stack(fit: StackFit.expand, children: [
                  _HotelImageOrGradient(hotel: h, height: 160),
                  Positioned(
                    top: 12, right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xCC070B1E),
                        borderRadius: kBRxs,
                        border: Border.all(
                            color: h.accent.withOpacity(0.35)),
                      ),
                      child: Text(
                        '${h.priceLabel}/night',
                        style: kTs(
                            size: 12.5,
                            color: h.accent,
                            weight: FontWeight.w800),
                      ),
                    ),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(h.name,
                              style:
                              kTs(size: 16, weight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 8),
                        SmallRatingChip(
                            rating: h.rating,
                            reviews: h.reviewCount),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      Icon(CupertinoIcons.location_fill,
                          size: 12, color: h.accent),
                      const SizedBox(width: 4),
                      Text(h.fullLocation,
                          style: kTs(
                              size: 13, color: h.accentMid)),
                    ]),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: h.amenities.take(4).map((a) =>
                          _MiniChip(label: a, color: h.accent),
                      ).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── PRIVATE HELPERS ──────────────────────────────────────────────────────────

class _HotelImageOrGradient extends StatelessWidget {
  final models.HotelModel hotel; // <-- updated
  final double height;

  const _HotelImageOrGradient({required this.hotel, required this.height});

  @override
  Widget build(BuildContext context) {
    return Stack(fit: StackFit.expand, children: [
      Container(
        decoration: BoxDecoration(gradient: hotel.gradient),
        child: Center(
          child: Text(hotel.emoji,
              style: TextStyle(fontSize: height * 0.44)),
        ),
      ),
      Image.asset(
        hotel.listingImage,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      ),
      Positioned(
        bottom: 0, left: 0, right: 0,
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0x00000000),
                const Color(0x55000000),
              ],
            ),
          ),
        ),
      ),
    ]);
  }
}

class _MiniChip extends StatelessWidget {
  final String label;
  final Color color;
  const _MiniChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: kBRxs,
        border: Border.all(color: color.withOpacity(0.22), width: 0.8),
      ),
      child: Text(label,
          style: kTs(size: 11, color: color, weight: FontWeight.w600)),
    );
  }
}