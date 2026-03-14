import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import '../core/constants.dart';

// =============================================================================
// VOYAGER — user_model.dart
// =============================================================================

enum LoyaltyTier { silver, gold, platinum }

extension LoyaltyTierX on LoyaltyTier {
  String get label {
    switch (this) {
      case LoyaltyTier.silver:   return 'Silver';
      case LoyaltyTier.gold:     return 'Gold';
      case LoyaltyTier.platinum: return 'Platinum';
    }
  }

  String get emoji {
    switch (this) {
      case LoyaltyTier.silver:   return '🥈';
      case LoyaltyTier.gold:     return '🏆';
      case LoyaltyTier.platinum: return '💎';
    }
  }

  Color get color {
    switch (this) {
      case LoyaltyTier.silver:   return kTextMid;
      case LoyaltyTier.gold:     return kGold;
      case LoyaltyTier.platinum: return kPurple;
    }
  }

  Color get bgColor {
    switch (this) {
      case LoyaltyTier.silver:   return kTextMid.withOpacity(0.12);
      case LoyaltyTier.gold:     return kGold.withOpacity(0.14);
      case LoyaltyTier.platinum: return kPurple.withOpacity(0.14);
    }
  }

  String get badgeLabel => '${emoji}  $label Member';
}

// ─── USER MODEL ───────────────────────────────────────────────────────────────

class UserModel {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String avatarAsset;
  final LoyaltyTier loyaltyTier;
  final int tripCount;
  final int countriesCount;
  final int loyaltyPoints;
  final String nationality;
  final String currency;

  const UserModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.avatarAsset,
    required this.loyaltyTier,
    required this.tripCount,
    required this.countriesCount,
    required this.loyaltyPoints,
    this.nationality = 'United States',
    this.currency = 'USD',
  });

  String get fullName    => '$firstName $lastName';
  String get initials    => '${firstName[0]}${lastName[0]}';
  String get greeting    => 'Good morning, $firstName  👋';
  String get pointsLabel => '$loyaltyPoints pts';
}

// ─── STATIC DUMMY USER ────────────────────────────────────────────────────────

final kDummyUser = UserModel(
  firstName: 'Alex',
  lastName: 'Chen',
  email: 'alex.chen@voyager.app',
  phone: '+1 (555) 012-3456',
  avatarAsset: Assets.avatarPlaceholder,
  loyaltyTier: LoyaltyTier.gold,
  tripCount: 12,
  countriesCount: 8,
  loyaltyPoints: 2450,
  nationality: 'United States',
  currency: 'USD',
);