import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import 'hotel_model.dart';

// =============================================================================
// VOYAGER — booking_model.dart
// =============================================================================

enum BookingStatus { upcoming, completed, cancelled }

extension BookingStatusX on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.upcoming:  return 'Upcoming';
      case BookingStatus.completed: return 'Completed';
      case BookingStatus.cancelled: return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case BookingStatus.upcoming:  return kBlue;
      case BookingStatus.completed: return kGreen;
      case BookingStatus.cancelled: return kCoral;
    }
  }

  Color get bgColor {
    switch (this) {
      case BookingStatus.upcoming:  return kBlue.withOpacity(0.14);
      case BookingStatus.completed: return kGreen.withOpacity(0.12);
      case BookingStatus.cancelled: return kCoral.withOpacity(0.12);
    }
  }

  Color get borderColor {
    switch (this) {
      case BookingStatus.upcoming:  return kBlue.withOpacity(0.30);
      case BookingStatus.completed: return kGreen.withOpacity(0.28);
      case BookingStatus.cancelled: return kCoral.withOpacity(0.28);
    }
  }

  bool get isUpcoming  => this == BookingStatus.upcoming;
  bool get isCompleted => this == BookingStatus.completed;
  bool get isCancelled => this == BookingStatus.cancelled;
}

// ─── PAYMENT METHOD ──────────────────────────────────────────────────────────

enum PaymentMethod { visa, mastercard, paypal }

extension PaymentMethodX on PaymentMethod {
  String get label {
    switch (this) {
      case PaymentMethod.visa:       return 'Visa';
      case PaymentMethod.mastercard: return 'Mastercard';
      case PaymentMethod.paypal:     return 'PayPal';
    }
  }

  String get assetPath {
    switch (this) {
      case PaymentMethod.visa:       return 'assets/images/payment/visa_icon.png';
      case PaymentMethod.mastercard: return 'assets/images/payment/mastercard_icon.png';
      case PaymentMethod.paypal:     return 'assets/images/payment/paypal_icon.png';
    }
  }
}

// ─── BOOKING MODEL ───────────────────────────────────────────────────────────

class BookingModel {
  final String id;
  final HotelModel hotel;
  final DateTime checkIn;
  final DateTime checkOut;
  final int adults;
  final int children;
  final String roomType;
  final PaymentMethod paymentMethod;
  final BookingStatus status;

  const BookingModel({
    required this.id,
    required this.hotel,
    required this.checkIn,
    required this.checkOut,
    required this.adults,
    required this.children,
    required this.roomType,
    this.paymentMethod = PaymentMethod.visa,
    required this.status,
  });

  // ── Computed ──────────────────────────────────────────────────────────────

  int get nights => checkOut.difference(checkIn).inDays.clamp(1, 365);
  int get totalGuests => adults + children;

  double get subTotal   => hotel.pricePerNight * nights;
  double get taxAmount  => subTotal * 0.12;
  double get totalPrice => subTotal + taxAmount;

  String get subTotalLabel  => '\$${subTotal.toInt()}';
  String get taxLabel       => '\$${taxAmount.toStringAsFixed(2)}';
  String get totalLabel     => '\$${totalPrice.toStringAsFixed(2)}';
  String get nightsLabel    => nights == 1 ? '1 night' : '$nights nights';
  String get guestsLabel    => totalGuests == 1 ? '1 guest' : '$totalGuests guests';

  // ── Date display ──────────────────────────────────────────────────────────

  static const _months = [
    '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  String get checkInDisplay  =>
      '${_months[checkIn.month]} ${checkIn.day}, ${checkIn.year}';
  String get checkOutDisplay =>
      '${_months[checkOut.month]} ${checkOut.day}, ${checkOut.year}';
  String get dateRangeDisplay => '$checkInDisplay → $checkOutDisplay';

  // ── Convenience ───────────────────────────────────────────────────────────

  Color get accentColor => hotel.accent;

  BookingModel copyWith({BookingStatus? status}) => BookingModel(
    id: id, hotel: hotel,
    checkIn: checkIn, checkOut: checkOut,
    adults: adults, children: children,
    roomType: roomType,
    paymentMethod: paymentMethod,
    status: status ?? this.status,
  );
}

// ─── BOOKING FORM STATE ───────────────────────────────────────────────────────
// Mutable state holder passed from BookingFormScreen → PaymentScreen

class BookingDraft {
  DateTime checkIn;
  DateTime checkOut;
  int adults;
  int children;
  String roomType;
  PaymentMethod paymentMethod;

  BookingDraft({
    required this.checkIn,
    required this.checkOut,
    this.adults = 2,
    this.children = 0,
    this.roomType = 'Deluxe Suite',
    this.paymentMethod = PaymentMethod.visa,
  });

  int get nights => checkOut.difference(checkIn).inDays.clamp(1, 365);
  int get totalGuests => adults + children;

  double subTotal(double pricePerNight)   => pricePerNight * nights;
  double taxAmount(double pricePerNight)  => subTotal(pricePerNight) * 0.12;
  double grandTotal(double pricePerNight) => subTotal(pricePerNight) + taxAmount(pricePerNight);

  // Validate check-out is always after check-in
  void setCheckIn(DateTime date) {
    checkIn = date;
    if (checkOut.isBefore(checkIn.add(const Duration(days: 1)))) {
      checkOut = checkIn.add(const Duration(days: 1));
    }
  }

  void setCheckOut(DateTime date) {
    if (date.isAfter(checkIn)) checkOut = date;
  }

  BookingModel toModel({
    required String id,
    required HotelModel hotel,
  }) =>
      BookingModel(
        id: id, hotel: hotel,
        checkIn: checkIn, checkOut: checkOut,
        adults: adults, children: children,
        roomType: roomType, paymentMethod: paymentMethod,
        status: BookingStatus.upcoming,
      );
}

// ─── STATIC DUMMY BOOKINGS ────────────────────────────────────────────────────

List<BookingModel> buildDummyBookings(List<HotelModel> hotels) => [
  BookingModel(
    id: 'BK-2401',
    hotel: hotels[0],
    checkIn:  DateTime(2024, 12, 15),
    checkOut: DateTime(2024, 12, 20),
    adults: 2, children: 0,
    roomType: 'Deluxe Suite',
    status: BookingStatus.upcoming,
  ),
  BookingModel(
    id: 'BK-2318',
    hotel: hotels[2],
    checkIn:  DateTime(2024, 10, 3),
    checkOut: DateTime(2024, 10, 7),
    adults: 2, children: 1,
    roomType: 'Sea View Suite',
    status: BookingStatus.completed,
  ),
  BookingModel(
    id: 'BK-2301',
    hotel: hotels[1],
    checkIn:  DateTime(2024, 3, 28),
    checkOut: DateTime(2024, 4, 2),
    adults: 2, children: 0,
    roomType: 'Tatami Suite',
    status: BookingStatus.completed,
  ),
  BookingModel(
    id: 'BK-2210',
    hotel: hotels[4],
    checkIn:  DateTime(2023, 1, 10),
    checkOut: DateTime(2023, 1, 15),
    adults: 2, children: 0,
    roomType: 'Aurora Cabin',
    status: BookingStatus.completed,
  ),
];