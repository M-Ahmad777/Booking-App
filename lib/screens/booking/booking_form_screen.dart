import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../models/hotel_model.dart' as models; // <-- prefixed to fix ambiguity
import '../../models/booking_model.dart';
import '../../animations/fade_slide.dart';
import '../../widgets/grad_button.dart';
import '../../widgets/section_header.dart';
import 'payment_screen.dart';

class BookingFormScreen extends StatefulWidget {
  final models.HotelModel hotel; // <-- prefixed

  const BookingFormScreen({super.key, required this.hotel});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  late BookingDraft _draft;

  @override
  void initState() {
    super.initState();
    _draft = BookingDraft(
      checkIn: DateTime.now().add(const Duration(days: 7)),
      checkOut: DateTime.now().add(const Duration(days: 12)),
    );
  }

  models.HotelModel get h => widget.hotel; // <-- prefixed

  void _pickDate(bool isCI) {
    showCupertinoModalPopup(
      context: context,
      builder: (_) =>
          Container(
            height: 320,
            decoration: const BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 14, 0),
                    child: Row(
                      children: [
                        Text(
                          isCI ? 'Check-In Date' : 'Check-Out Date',
                          style: kHeadingSM,
                        ),
                        const Spacer(),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.pop(context),
                          child: Text('Done',
                              style: kTs(
                                  color: kBlue, weight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ),
                  Container(height: 0.5, color: kBorder),
                  Expanded(
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: isCI ? _draft.checkIn : _draft.checkOut,
                      minimumDate: isCI
                          ? DateTime.now()
                          : _draft.checkIn.add(const Duration(days: 1)),
                      onDateTimeChanged: (d) =>
                          setState(() {
                            if (isCI) {
                              _draft.setCheckIn(d);
                            } else {
                              _draft.setCheckOut(d);
                            }
                          }),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  void _pickGuests() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) =>
          StatefulBuilder(
            builder: (ctx, set) =>
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
                  decoration: const BoxDecoration(
                    color: kSurface,
                    borderRadius: BorderRadius.vertical(
                        top: Radius.circular(26)),
                  ),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text('Guests', style: kHeadingSM),
                            const Spacer(),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              onPressed: () => Navigator.pop(context),
                              child: Text('Done',
                                  style: kTs(color: kBlue, weight: FontWeight
                                      .w700)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _guestRow(
                            'Adults', 'Age 18+', _draft.adults, true, set),
                        const SizedBox(height: 6),
                        Container(height: 0.5, color: kBorder),
                        const SizedBox(height: 6),
                        _guestRow(
                            'Children', 'Age 2–17', _draft.children, false,
                            set),
                      ],
                    ),
                  ),
                ),
          ),
    );
  }

  Widget _guestRow(String title, String sub, int count, bool isAdult,
      StateSetter set) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: kTs(size: 15.5, weight: FontWeight.w600)),
              Text(sub, style: kCaption),
            ],
          ),
        ),
        _stepBtn(CupertinoIcons.minus, () {
          set(() {
            setState(() {
              if (isAdult && _draft.adults > 1) _draft.adults--;
              if (!isAdult && _draft.children > 0) _draft.children--;
            });
          });
        }),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Text('$count',
              style: kTs(size: 20, weight: FontWeight.w800)),
        ),
        _stepBtn(CupertinoIcons.plus, () {
          set(() {
            setState(() {
              if (isAdult && _draft.adults < 8) _draft.adults++;
              if (!isAdult && _draft.children < 6) _draft.children++;
            });
          });
        }),
      ],
    );
  }

  Widget _stepBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: kBlue.withOpacity(0.14),
          border: Border.all(color: kBlue.withOpacity(0.35), width: 0.9),
        ),
        child: Icon(icon, size: 15, color: kBlue),
      ),
    );
  }

  void _pickRoom() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) =>
          Container(
            height: 300,
            decoration: const BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 14, 0),
                    child: Row(
                      children: [
                        Text('Room Type', style: kHeadingSM),
                        const Spacer(),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.pop(context),
                          child: Text('Done',
                              style: kTs(
                                  color: kBlue, weight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ),
                  Container(height: 0.5, color: kBorder),
                  Expanded(
                    child: CupertinoPicker(
                      itemExtent: 44,
                      scrollController: FixedExtentScrollController(
                        initialItem: kRoomTypes.indexOf(_draft.roomType),
                      ),
                      onSelectedItemChanged: (i) =>
                          setState(() => _draft.roomType = kRoomTypes[i]),
                      children: kRoomTypes
                          .map((r) =>
                          Center(
                            child: Text(r, style: kTs(size: 16)),
                          ))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nights = _draft.nights;
    final sub = h.pricePerNight * nights;
    final tax = sub * 0.12;
    final total = sub + tax;

    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // ... rest of your Slivers remain unchanged
                ],
              ),
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                    child: GradButton(
                      label: 'Continue to Payment',
                      colors: [h.accent, h.accentDeep],
                      onTap: () =>
                          Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) =>
                                  PaymentScreen(
                                    hotel: h,
                                    draft: _draft,
                                  ),
                            ),
                          ),
                    ),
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