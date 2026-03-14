import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart'; // for kBgGrad, kPrimaryGrad, kBlue, kTeal, kCard, etc.
import '../../core/constants.dart' as constants; // for numeric constants like kBannerHeight, kCategoryItemH, kCategoryItemW
import '../../models/hotel_model.dart' as hotelModel; // kHotels, kFeaturedHotels
import '../../models/category_model.dart' as categoryModel; // kBanners, kCategories
import '../../models/user_model.dart' as userModel; // kDummyUser

import '../../animations/fade_slide.dart';
import '../../animations/parallax_scroll.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/section_header.dart';
import '../detail/hotel_detail_screen.dart';
import '../search/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _bannerCtrl = PageController(viewportFraction: 0.88);
  int _bannerIdx = 0;
  int _catIdx = 0;

  @override
  void dispose() {
    _bannerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad), // from theme.dart
        child: SafeArea(
          bottom: false,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _header()),
              SliverToBoxAdapter(child: _searchBar()),
              SliverToBoxAdapter(child: _banners()),
              SliverToBoxAdapter(child: _categories()),
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Featured Stays',
                  actionLabel: 'See All',
                  onAction: () {},
                ),
              ),
              SliverToBoxAdapter(child: _featuredRow()),
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'All Properties',
                  actionLabel: 'See All',
                  onAction: () {},
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(bottom: 110),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (ctx, i) => ScrollRevealItem(
                      index: i,
                      child: HotelListCard(
                        hotel: hotelModel.kHotels[i],
                        onTap: () => Navigator.of(ctx).push(
                          CupertinoPageRoute(
                            builder: (_) =>
                                HotelDetailScreen(hotel: hotelModel.kHotels[i]),
                          ),
                        ),
                      ),
                    ),
                    childCount: hotelModel.kHotels.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
      child: FadeSlide(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good morning,',
                    style: kTs(
                      size: 12.5,
                      color: kTextDim,
                      weight: FontWeight.w500,
                      spacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${userModel.kDummyUser.firstName} ${userModel.kDummyUser.lastName} 👋',
                    style: kTs(size: 22, weight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            _iconBtn(CupertinoIcons.bell_fill),
            const SizedBox(width: 10),
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: kPrimaryGrad,
                border: Border.all(
                  color: kBlue.withOpacity(0.5),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  userModel.kDummyUser.initials,
                  style: kTs(size: 13, weight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: kBRmd,
          border: Border.all(color: kBorder, width: 0.8),
        ),
        child: Icon(icon, color: kTextMid, size: 17),
      ),
    );
  }

  Widget _searchBar() {
    return FadeSlide(
      delay: const Duration(milliseconds: 80),
      child: GestureDetector(
        onTap: () => Navigator.of(context).push(
          CupertinoPageRoute(builder: (_) => const SearchScreen()),
        ),
        child: Container(
          margin: const EdgeInsets.fromLTRB(24, 18, 24, 0),
          height: 52,
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: kBRmd,
            border: Border.all(color: kBorder),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              const Icon(CupertinoIcons.search, color: kBlue, size: 17),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Where to next?',
                  style: kTs(color: kTextDim, size: 14.5),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: kBlue.withOpacity(0.13),
                  borderRadius: kBRxs,
                  border: Border.all(color: kBlue.withOpacity(0.28)),
                ),
                child: Text(
                  'Search',
                  style: kTs(size: 11.5, color: kBlue, weight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _banners() {
    return FadeSlide(
      delay: const Duration(milliseconds: 130),
      child: Column(
        children: [
          const SizedBox(height: 26),
          SizedBox(
            height: constants.kBannerHeight,
            child: PageView.builder(
              controller: _bannerCtrl,
              onPageChanged: (i) => setState(() => _bannerIdx = i),
              itemCount: categoryModel.kBanners.length,
              itemBuilder: (_, i) {
                final b = categoryModel.kBanners[i];
                final active = i == _bannerIdx;
                return AnimatedScale(
                  scale: active ? 1.0 : 0.95,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      borderRadius: kBRxl,
                      boxShadow: [
                        BoxShadow(
                          color: b.accent.withOpacity(0.30),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          b.assetPath,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(decoration: BoxDecoration(gradient: b.gradient)),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                b.gradColors.first.withOpacity(0.75),
                                b.gradColors.last.withOpacity(0.30),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(categoryModel.kBanners.length, (i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _bannerIdx ? 22 : 6,
                height: 6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: i == _bannerIdx ? kBlue : kBorder,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _categories() {
    return FadeSlide(
      delay: const Duration(milliseconds: 180),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 14),
            child: Text('Browse Category', style: kHeadingMD),
          ),
          SizedBox(
            height: constants.kCategoryItemH,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const BouncingScrollPhysics(),
              itemCount: categoryModel.kCategories.length,
              itemBuilder: (_, i) {
                final c = categoryModel.kCategories[i];
                final sel = i == _catIdx;
                return GestureDetector(
                  onTap: () => setState(() => _catIdx = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    margin: const EdgeInsets.only(right: 12),
                    width: constants.kCategoryItemW,
                    decoration: BoxDecoration(
                      color: sel ? c.color.withOpacity(0.16) : kCard,
                      borderRadius: kBRlg,
                      border: Border.all(
                        color: sel ? c.color.withOpacity(0.55) : kBorder,
                        width: sel ? 1.3 : 0.8,
                      ),
                      boxShadow: sel
                          ? [
                        BoxShadow(
                          color: c.color.withOpacity(0.20),
                          blurRadius: 12,
                        )
                      ]
                          : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          c.assetPath,
                          width: 28,
                          height: 28,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            CupertinoIcons.star_fill,
                            color: c.color,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          c.name,
                          style: kTs(
                            size: 10.5,
                            color: sel ? c.color : kTextDim,
                            weight: sel ? FontWeight.w700 : FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _featuredRow() {
    return FadeSlide(
      delay: const Duration(milliseconds: 220),
      child: SizedBox(
        height: constants.kFeaturedCardH,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          physics: const BouncingScrollPhysics(),
          itemCount: hotelModel.kFeaturedHotels.length,
          itemBuilder: (ctx, i) {
            final h = hotelModel.kFeaturedHotels[i];
            return HotelFeaturedCard(
              hotel: h,
              onTap: () => Navigator.of(ctx).push(
                CupertinoPageRoute(
                  builder: (_) => HotelDetailScreen(hotel: h),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}