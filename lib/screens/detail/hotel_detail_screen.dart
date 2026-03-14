import 'dart:ui';
import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/hotel_model.dart';
import '../../animations/parallax_scroll.dart';
import '../../animations/fade_slide.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/rating_chip.dart';
import '../../widgets/amenity_chip.dart';
import '../../widgets/grad_button.dart';
import '../booking/booking_form_screen.dart';

class HotelDetailScreen extends StatefulWidget {
  final HotelModel hotel;
  const HotelDetailScreen({super.key, required this.hotel});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen>
    with SingleTickerProviderStateMixin {
  final _scroll = ScrollController();
  bool _fav = false;
  late AnimationController _heartCtrl;
  late Animation<double> _heartScale;

  @override
  void initState() {
    super.initState();
    _heartCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 460),
    );
    _heartScale = Tween(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(parent: _heartCtrl, curve: Curves.elasticOut),
    );
    _scroll.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _heartCtrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  double get _heroOpacity {
    if (!_scroll.hasClients) return 1.0;
    return (1.0 - (_scroll.offset / 220)).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.hotel;
    const heroH = 320.0;

    return CupertinoPageScaffold(
      child: Stack(
        children: [
          CustomScrollView(
            controller: _scroll,
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _hero(h, heroH)),
              SliverToBoxAdapter(child: _body(h)),
            ],
          ),

          Positioned(
            top: 0, left: 0, right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                child: Row(
                  children: [
                    _navBtn(CupertinoIcons.arrow_left, () => Navigator.pop(context)),
                    const Spacer(),
                    _navBtn(CupertinoIcons.share, () {}),
                    const SizedBox(width: 8),
                    ScaleTransition(
                      scale: _heartScale,
                      child: _navBtn(
                        _fav
                            ? CupertinoIcons.heart_fill
                            : CupertinoIcons.heart,
                            () {
                          setState(() => _fav = !_fav);
                          _heartCtrl.forward(from: 0);
                        },
                        iconColor: _fav ? kCoral : kText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 0, left: 0, right: 0,
            child: SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [const Color(0x00070B1E), kBg, kBg],
                  ),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('From', style: kCaption),
                        Text(
                          h.priceLabel,
                          style: kTs(
                            size: 24,
                            weight: FontWeight.w900,
                            color: h.accent,
                          ),
                        ),
                        Text('per night', style: kCaption),
                      ],
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: GradButton(
                        label: 'Book Now',
                        colors: [h.accent, h.accentDeep],
                        height: 56,
                        onTap: () => Navigator.of(context).push(
                          CupertinoPageRoute(
                            builder: (_) => BookingFormScreen(hotel: h),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero(HotelModel h, double heroH) {
    return SizedBox(
      height: heroH,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ParallaxHero(
            height: heroH,
            scrollController: _scroll,
            child: Container(
              decoration: BoxDecoration(gradient: h.heroGradient),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    h.listingImage,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                  Center(
                    child: Opacity(
                      opacity: _heroOpacity,
                      child: Text(
                        h.emoji,
                        style: const TextStyle(fontSize: 100),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [const Color(0x00070B1E), kBg],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 64, left: 22,
            child: DarkGlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              radius: kBRsm,
              child: LargeRatingChip(
                rating: h.rating,
                reviews: h.reviewCount,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(HotelModel h) {
    return Container(
      color: kBg,
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 190),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeSlide(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(h.name, style: kHeadingXL),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Icon(CupertinoIcons.location_fill,
                              size: 13, color: h.accent),
                          const SizedBox(width: 4),
                          Text(
                            h.fullLocation,
                            style: kTs(
                              size: 13.5,
                              color: h.accent,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      h.priceLabel,
                      style: kTs(
                        size: 24,
                        weight: FontWeight.w900,
                        color: h.accent,
                      ),
                    ),
                    Text('/ night', style: kCaption),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlide(
            delay: const Duration(milliseconds: 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Amenities', style: kHeadingSM),
                const SizedBox(height: 12),
                AmenityWrap(
                  amenities: h.amenities,
                  accentColor: h.accent,
                  large: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlide(
            delay: const Duration(milliseconds: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About', style: kHeadingSM),
                const SizedBox(height: 10),
                Text(h.description, style: kBodyMD),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlide(
            delay: const Duration(milliseconds: 150),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Location', style: kHeadingSM),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: kBRlg,
                  child: SizedBox(
                    height: 150,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/map/map_placeholder.png',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: kCard,
                            child: CustomPaint(painter: _MapGrid()),
                          ),
                        ),
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: kBg.withOpacity(0.88),
                              borderRadius: kBRsm,
                              border: Border.all(
                                  color: h.accent.withOpacity(0.4)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  'assets/images/map/map_pin_hotel.png',
                                  width: 18,
                                  height: 22,
                                  errorBuilder: (_, __, ___) => Icon(
                                    CupertinoIcons.location_fill,
                                    color: h.accent,
                                    size: 14,
                                  ),
                                ),
                                const SizedBox(width: 7),
                                Text(
                                  h.fullLocation,
                                  style: kTs(
                                    size: 13,
                                    color: h.accent,
                                    weight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _navBtn(IconData icon, VoidCallback onTap, {Color? iconColor}) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kGlassDark,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: kGlassBorder, width: 0.8),
            ),
            child: Icon(icon, color: iconColor ?? kText, size: 18),
          ),
        ),
      ),
    );
  }
}

class _MapGrid extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = kBorder.withOpacity(0.6)
      ..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 36) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += 36) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}