import 'package:flutter/cupertino.dart';
import 'theme.dart'; // your custom colors like kBlue, kPink, kGreen, etc.

// =============================================================================
// VOYAGER — constants.dart
// All static/dummy data, asset paths, and route name strings live here.
// =============================================================================

// ─── ASSET PATHS ─────────────────────────────────────────────────────────────

class Assets {
  Assets._();

  // Branding
  static const String appIcon         = 'assets/images/branding/app_icon.png';
  static const String splashLogo      = 'assets/images/branding/splash_logo.png';
  static const String splashBg        = 'assets/images/branding/splash_background.png';

  // Onboarding
  static const String onboarding1     = 'assets/images/onboarding/onboarding_1.png';
  static const String onboarding2     = 'assets/images/onboarding/onboarding_2.png';
  static const String onboarding3     = 'assets/images/onboarding/onboarding_3.png';

  // Auth
  static const String googleIcon      = 'assets/images/auth/google_icon.png';
  static const String appleIcon       = 'assets/images/auth/apple_icon.png';
  static const String facebookIcon    = 'assets/images/auth/facebook_icon.png';
  static const String authBg          = 'assets/images/auth/auth_background.png';

  // Banners
  static const String banner1         = 'assets/images/banners/home_banner_1.png';
  static const String banner2         = 'assets/images/banners/home_banner_2.png';
  static const String banner3         = 'assets/images/banners/home_banner_3.png';

  // Categories
  static const String catHotels       = 'assets/images/categories/category_hotels.png';
  static const String catFlights      = 'assets/images/categories/category_flights.png';
  static const String catCars         = 'assets/images/categories/category_cars.png';
  static const String catRestaurants  = 'assets/images/categories/category_restaurants.png';
  static const String catTours        = 'assets/images/categories/category_tours.png';
  static const String catTrains       = 'assets/images/categories/category_trains.png';

  // Listings
  static const String hotelImg1       = 'assets/images/listings/hotel_placeholder_1.png';
  static const String hotelImg2       = 'assets/images/listings/hotel_placeholder_2.png';
  static const String restaurantImg   = 'assets/images/listings/restaurant_placeholder.png';
  static const String carImg          = 'assets/images/listings/car_placeholder.png';

  // Illustrations
  static const String emptySearch     = 'assets/images/illustrations/empty_search.png';
  static const String emptyBookings   = 'assets/images/illustrations/empty_bookings.png';
  static const String emptyFavorites  = 'assets/images/illustrations/empty_favorites.png';
  static const String bookingSuccess  = 'assets/images/illustrations/booking_success.png';
  static const String paymentSuccess  = 'assets/images/illustrations/payment_success.png';
  static const String noInternet      = 'assets/images/illustrations/no_internet.png';

  // Profile
  static const String avatarPlaceholder = 'assets/images/profile/avatar_placeholder.png';
  static const String profileBanner     = 'assets/images/profile/profile_banner.png';

  // Payment icons
  static const String visaIcon        = 'assets/images/payment/visa_icon.png';
  static const String mastercardIcon  = 'assets/images/payment/mastercard_icon.png';
  static const String paypalIcon      = 'assets/images/payment/paypal_icon.png';

  // Map
  static const String mapPinHotel      = 'assets/images/map/map_pin_hotel.png';
  static const String mapPinRestaurant = 'assets/images/map/map_pin_restaurant.png';
  static const String mapPlaceholder   = 'assets/images/map/map_placeholder.png';
}

// ─── ROUTE NAMES ─────────────────────────────────────────────────────────────

class Routes {
  Routes._();
  static const String splash       = '/';
  static const String onboarding   = '/onboarding';
  static const String main         = '/main';
  static const String hotelDetail  = '/hotel-detail';
  static const String bookingForm  = '/booking-form';
  static const String payment      = '/payment';
  static const String confirmation = '/confirmation';
}

// ─── MODELS ──────────────────────────────────────────────────────────────────

class HotelModel {
  final String id;
  final String emoji;
  final String name;
  final String location;
  final String country;
  final String description;
  final double pricePerNight;
  final double rating;
  final int reviewCount;
  final List<String> amenities;
  final List<Color> gradColors;
  final String listingImage;
  final bool isFeatured;

  const HotelModel({
    required this.id,
    required this.emoji,
    required this.name,
    required this.location,
    required this.country,
    required this.description,
    required this.pricePerNight,
    required this.rating,
    required this.reviewCount,
    required this.amenities,
    required this.gradColors,
    required this.listingImage,
    this.isFeatured = false,
  });

  Color get accent => gradColors.last;
  String get priceLabel => '\$${pricePerNight.toInt()}';
}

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

class BannerModel {
  final String title;
  final String subtitle;
  final String assetPath;
  final List<Color> gradColors;
  const BannerModel({
    required this.title,
    required this.subtitle,
    required this.assetPath,
    required this.gradColors,
  });
}

class BookingModel {
  final String id;
  final HotelModel hotel;
  final DateTime checkIn;
  final DateTime checkOut;
  final int adults;
  final int children;
  final String roomType;
  final double totalPrice;
  final BookingStatus status;

  const BookingModel({
    required this.id,
    required this.hotel,
    required this.checkIn,
    required this.checkOut,
    required this.adults,
    required this.children,
    required this.roomType,
    required this.totalPrice,
    required this.status,
  });

  int get nights => checkOut.difference(checkIn).inDays;
}

enum BookingStatus { upcoming, completed, cancelled }

class UserModel {
  final String name;
  final String email;
  final String avatarAsset;
  final String loyaltyTier;
  final int tripCount;
  final int countriesCount;
  final int loyaltyPoints;

  const UserModel({
    required this.name,
    required this.email,
    required this.avatarAsset,
    required this.loyaltyTier,
    required this.tripCount,
    required this.countriesCount,
    required this.loyaltyPoints,
  });
}

// ─── STATIC DATA ─────────────────────────────────────────────────────────────

final kDummyUser = UserModel(
  name: 'Alex Chen',
  email: 'alex.chen@voyager.app',
  avatarAsset: Assets.avatarPlaceholder,
  loyaltyTier: 'Gold',
  tripCount: 12,
  countriesCount: 8,
  loyaltyPoints: 2450,
);

// ─── SAMPLE HOTELS, CATEGORIES, BANNERS (kept same as original) ─────────────

final List<HotelModel> kHotels = [ /* keep your original hotel list here */ ];
final List<CategoryModel> kCategories = [ /* keep your original categories here */ ];
final List<BannerModel> kBanners = [ /* keep your original banners here */ ];
final List<BookingModel> kDummyBookings = [ /* keep your original bookings here */ ];

// ─── ROOM TYPES ──────────────────────────────────────────────────────────────

const List<String> kRoomTypes = [
  'Standard Room',
  'Superior Room',
  'Deluxe Suite',
  'Junior Suite',
  'Presidential Suite',
];

// ─── MENU ITEMS ──────────────────────────────────────────────────────────────

class MenuItemData {
  final String label;
  final IconData icon;
  final Color color;
  const MenuItemData(this.label, this.icon, this.color);
}

final List<MenuItemData> kAccountMenu = [
  MenuItemData('Personal Info',      CupertinoIcons.person_fill,        kBlue),
  MenuItemData('Payment Methods',    CupertinoIcons.creditcard_fill,    kTeal),
  MenuItemData('Travel Documents',   CupertinoIcons.doc_fill,           kGold),
  MenuItemData('Loyalty Points',     CupertinoIcons.star_fill,          kCoral),
];

final List<MenuItemData> kPreferencesMenu = [
  MenuItemData('Notifications',       CupertinoIcons.bell_fill,          kPurple),
  MenuItemData('Currency & Language', CupertinoIcons.globe,              kTeal),
  MenuItemData('Privacy & Security',  CupertinoIcons.lock_fill,          kCoral),
  MenuItemData('Accessibility',       CupertinoIcons.hand_thumbsup_fill, kBlue),
];

final List<MenuItemData> kSupportMenu = [
  MenuItemData('Help Center',   CupertinoIcons.question_circle_fill, kBlue),
  MenuItemData('Contact Us',    CupertinoIcons.chat_bubble_fill,     kTeal),
  MenuItemData('Rate Voyager',  CupertinoIcons.star_fill,            kGold),
];

// ─── MISC CONSTANTS ─────────────────────────────────────────────────────────

const List<String> kSearchFilters = ['All', 'Hotels', 'Resorts', 'Villas', 'Unique'];

const double kBottomNavHeight  = 83.0;
const double kTabBarHeight     = 49.0;
const double kStatusBarPad     = 44.0;
const double kBannerHeight     = 178.0;
const double kFeaturedCardW    = 192.0;
const double kFeaturedCardH    = 228.0;
const double kListCardH        = 94.0;
const double kCategoryItemW    = 72.0;
const double kCategoryItemH    = 86.0;