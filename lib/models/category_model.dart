import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import '../core/constants.dart';

// =============================================================================
// VOYAGER — category_model.dart
// Categories (home filter row) and Banners (hero carousel) models + data.
// =============================================================================

// ─── CATEGORY ────────────────────────────────────────────────────────────────

class CategoryModel {
  final String name;
  final String assetPath;
  final Color color;

  const CategoryModel({
    required this.name,
    required this.assetPath,
    required this.color,
  });
}

final List<CategoryModel> kCategories = [
  CategoryModel(name: 'Hotels',       assetPath: Assets.catHotels,      color: kBlue),
  CategoryModel(name: 'Flights',      assetPath: Assets.catFlights,     color: kCoral),
  CategoryModel(name: 'Cars',         assetPath: Assets.catCars,        color: kTeal),
  CategoryModel(name: 'Restaurants',  assetPath: Assets.catRestaurants, color: kPurple),
  CategoryModel(name: 'Tours',        assetPath: Assets.catTours,       color: kGold),
  CategoryModel(name: 'Trains',       assetPath: Assets.catTrains,      color: kPurple),
];

// ─── BANNER ───────────────────────────────────────────────────────────────────

class BannerModel {
  final String title;
  final String subtitle;
  final String tag;        // e.g. "🔥 Limited"
  final String assetPath;
  final List<Color> gradColors;

  const BannerModel({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.assetPath,
    required this.gradColors,
  });

  Color get accent => gradColors.last;

  LinearGradient get gradient => LinearGradient(
    colors: gradColors,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

final List<BannerModel> kBanners = [
  BannerModel(
    title: 'Summer Escape',
    subtitle: 'Up to 40% off\nMediterranean villas this season',
    tag: '🔥 Hot Deal',
    assetPath: Assets.banner1,
    gradColors: [const Color(0xFF0D2665), const Color(0xFF1A5AC8), kBlue],
  ),
  BannerModel(
    title: 'Asian Odyssey',
    subtitle: 'Kyoto cherry blossoms —\nlast slots this spring',
    tag: '🌸 Limited',
    assetPath: Assets.banner2,
    gradColors: [const Color(0xFF5A0A35), const Color(0xFFAA3068), kPink],
  ),
  BannerModel(
    title: 'Arctic Aurora',
    subtitle: 'Norway fjords — exclusive\nwinter aurora packages',
    tag: '❄️ Exclusive',
    assetPath: Assets.banner3,
    gradColors: [const Color(0xFF1A0A5A), const Color(0xFF5040B0), kPurple],
  ),
];

// ─── ONBOARDING SLIDE DATA ────────────────────────────────────────────────────

class OnboardingSlideData {
  final String assetPath;
  final String title;
  final String subtitle;
  final String chip1;
  final String chip2;
  final String chip3;
  final List<Color> gradColors;

  const OnboardingSlideData({
    required this.assetPath,
    required this.title,
    required this.subtitle,
    required this.chip1,
    required this.chip2,
    required this.chip3,
    required this.gradColors,
  });

  Color get accent => gradColors.last;
}

final List<OnboardingSlideData> kOnboardingSlides = [
  OnboardingSlideData(
    assetPath: Assets.onboarding1,
    title: 'Discover\nHidden Gems',
    subtitle: 'Explore 10,000+ curated destinations\nacross 180+ countries worldwide.',
    chip1: '🌍  180+ Countries',
    chip2: '⭐  Top Rated',
    chip3: '📍  Hand-Picked',
    gradColors: [const Color(0xFF070B1E), const Color(0xFF0D2665), kBlue],
  ),
  OnboardingSlideData(
    assetPath: Assets.onboarding2,
    title: 'Book in\nSeconds Flat',
    subtitle: 'Lightning-fast booking with instant\nconfirmation. No queues, no calls.',
    chip1: '⚡  Instant Book',
    chip2: '✅  Confirmed',
    chip3: '🔒  Secure Pay',
    gradColors: [const Color(0xFF070B1E), const Color(0xFF004D3A), kTeal],
  ),
  OnboardingSlideData(
    assetPath: Assets.onboarding3,
    title: 'Luxury at\nEvery Budget',
    subtitle: 'Boutique hideaways to 5-star palaces.\nUnlock exclusive member rates.',
    chip1: '💎  Exclusive Rates',
    chip2: '🏆  Gold Member',
    chip3: '💳  Easy Payment',
    gradColors: [const Color(0xFF070B1E), const Color(0xFF1A0A5A), kPurple],
  ),
];

// ─── SEARCH FILTERS ───────────────────────────────────────────────────────────

class SearchFilter {
  final String label;
  final Color? activeColor;

  const SearchFilter({required this.label, this.activeColor});
}

final List<SearchFilter> kSearchFilters = [
  SearchFilter(label: 'All',     activeColor: kBlue),
  SearchFilter(label: 'Hotels',  activeColor: kBlue),
  SearchFilter(label: 'Resorts', activeColor: kTeal),
  SearchFilter(label: 'Villas',  activeColor: kGold),
  SearchFilter(label: 'Unique',  activeColor: kPurple),
];