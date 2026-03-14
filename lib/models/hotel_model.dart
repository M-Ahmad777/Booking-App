import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import '../core/constants.dart';

// =============================================================================
// VOYAGER — hotel_model.dart
// =============================================================================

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

  // Convenience getters
  Color get accent        => gradColors.last;
  Color get accentMid     => gradColors[gradColors.length > 2 ? 1 : 0];
  Color get accentDeep    => gradColors.first;
  String get priceLabel   => '\$${pricePerNight.toInt()}';
  String get fullLocation => '$location, $country';
  String get ratingLabel  => rating.toStringAsFixed(1);
  String get reviewLabel  => reviewCount > 999
      ? '${(reviewCount / 1000).toStringAsFixed(1)}k reviews'
      : '$reviewCount reviews';

  LinearGradient get gradient => LinearGradient(
    colors: gradColors,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  LinearGradient get heroGradient => LinearGradient(
    colors: [accentDeep, accentMid, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Price calculation helpers
  double totalPrice(int nights) => pricePerNight * nights;
  double taxAmount(int nights)  => totalPrice(nights) * 0.12;
  double grandTotal(int nights) => totalPrice(nights) + taxAmount(nights);

  String totalLabel(int nights)  => '\$${totalPrice(nights).toInt()}';
  String taxLabel(int nights)    => '\$${taxAmount(nights).toStringAsFixed(2)}';
  String grandLabel(int nights)  => '\$${grandTotal(nights).toStringAsFixed(2)}';

  // Copy with — useful when toggling favourite state
  HotelModel copyWith({
    bool? isFeatured,
  }) =>
      HotelModel(
        id: id, emoji: emoji, name: name,
        location: location, country: country,
        description: description,
        pricePerNight: pricePerNight,
        rating: rating, reviewCount: reviewCount,
        amenities: amenities, gradColors: gradColors,
        listingImage: listingImage,
        isFeatured: isFeatured ?? this.isFeatured,
      );

  subtotal(int nights) {}
}

// ─── STATIC HOTEL DATA ───────────────────────────────────────────────────────

final List<HotelModel> kHotels = [
  HotelModel(
    id: 'h1', emoji: '🌊', isFeatured: true,
    name: 'Azure Palace Resort',
    location: 'Santorini', country: 'Greece',
    description:
    'Perched on the iconic caldera cliffs, Azure Palace offers breathtaking '
        'sunset views from every suite. Experience the pinnacle of Aegean luxury '
        'with infinity pools, private plunge pools, and world-class Michelin-starred '
        'cuisine overlooking the volcanic sea. Each villa features handcrafted '
        'Cycladic interiors and a dedicated concierge for a truly bespoke stay.',
    pricePerNight: 380, rating: 4.9, reviewCount: 2847,
    amenities: ['∞ Pool', 'Spa', 'Fine Dining', 'WiFi', 'Concierge', 'Bar', 'Terrace', 'Gym'],
    gradColors: [const Color(0xFF0D2B6B), const Color(0xFF1A5AC8), kBlue],
    listingImage: Assets.hotelImg1,
  ),
  HotelModel(
    id: 'h2', emoji: '🌸', isFeatured: true,
    name: 'The Sakura Ryokan',
    location: 'Kyoto', country: 'Japan',
    description:
    'A century-old Japanese inn blending exquisite craftsmanship with modern '
        'comforts. Cherry blossom gardens, healing onsen baths, and authentic '
        'kaiseki dining curated by master chefs await your arrival. Tatami rooms '
        'and yukata robes transport you to a timeless world of serenity.',
    pricePerNight: 295, rating: 4.8, reviewCount: 1523,
    amenities: ['Onsen', 'Garden', 'Kaiseki', 'WiFi', 'Breakfast', 'Tea Ceremony', 'Yukata', 'Massage'],
    gradColors: [const Color(0xFF5A0A35), const Color(0xFFB03070), kPink],
    listingImage: Assets.hotelImg2,
  ),
  HotelModel(
    id: 'h3', emoji: '⛵', isFeatured: true,
    name: 'Vela Marina Suite',
    location: 'Amalfi Coast', country: 'Italy',
    description:
    'Dramatic clifftop suites overlooking the sapphire Tyrrhenian Sea. '
        'Handcrafted Italian interiors, private sea-view terraces, and direct '
        'access to hidden coves below the cliffs. The in-house chef sources '
        'ingredients daily from local Amalfi fishermen and farmers.',
    pricePerNight: 520, rating: 4.9, reviewCount: 987,
    amenities: ['Beach', 'Pool', 'Restaurant', 'WiFi', 'Spa', 'Terrace', 'Boat Tours', 'Bar'],
    gradColors: [const Color(0xFF004D3A), const Color(0xFF008060), kGreen],
    listingImage: Assets.hotelImg1,
  ),
  HotelModel(
    id: 'h4', emoji: '🐪',
    name: 'Nomad Desert Camp',
    location: 'Sahara Desert', country: 'Morocco',
    description:
    'Luxury glamping in the heart of the Sahara. Silk-draped tents, camel '
        'treks at golden sunrise, astronomical stargazing sessions, and traditional '
        'Berber feasts under a sea of stars. Wake to an ocean of amber dunes '
        'with no sound but the wind.',
    pricePerNight: 210, rating: 4.7, reviewCount: 654,
    amenities: ['Breakfast', 'Camel Trek', 'Stargazing', 'WiFi', 'Pool', 'Bonfire', 'Desert Tour'],
    gradColors: [const Color(0xFF5A2D00), const Color(0xFFB56010), kOrange],
    listingImage: Assets.hotelImg2,
  ),
  HotelModel(
    id: 'h5', emoji: '❄️', isFeatured: true,
    name: 'Fjord Edge Lodge',
    location: 'Bergen', country: 'Norway',
    description:
    'Glass-and-timber cabins suspended above Norway\'s most spectacular fjord. '
        'Dedicated aurora viewing decks, heated stone floors, fresh seafood banquets, '
        'and kayaking through mirror-still waters. In winter, the Northern Lights '
        'dance right above your bed.',
    pricePerNight: 445, rating: 4.8, reviewCount: 1120,
    amenities: ['Aurora Deck', 'Sauna', 'Restaurant', 'WiFi', 'Kayaking', 'Hiking', 'Fireplace'],
    gradColors: [const Color(0xFF1A0A6B), const Color(0xFF5040C0), kPurple],
    listingImage: Assets.hotelImg1,
  ),
  HotelModel(
    id: 'h6', emoji: '🐚', isFeatured: true,
    name: 'Maldives Over-water Villa',
    location: 'Malé Atoll', country: 'Maldives',
    description:
    'Step directly into the Indian Ocean from your private glass-floor villa. '
        'Vibrant coral reefs, crystal-clear lagoons, personal butler service, and '
        'the unrivalled isolation of paradise. Watch turtles and manta rays glide '
        'beneath you through the glass floor panel.',
    pricePerNight: 890, rating: 5.0, reviewCount: 2103,
    amenities: ['Private Pool', 'Butler', 'Snorkeling', 'WiFi', 'Spa', 'Fine Dining', 'Sunset Cruise'],
    gradColors: [const Color(0xFF003D77), const Color(0xFF0077CC), kTeal],
    listingImage: Assets.hotelImg2,
  ),
];

// Helpers for filtering
List<HotelModel> get kFeaturedHotels => kHotels.where((h) => h.isFeatured).toList();

List<HotelModel> searchHotels(String query) {
  if (query.trim().isEmpty) return kHotels;
  final q = query.toLowerCase();
  return kHotels
      .where((h) =>
  h.name.toLowerCase().contains(q) ||
      h.location.toLowerCase().contains(q) ||
      h.country.toLowerCase().contains(q))
      .toList();
}