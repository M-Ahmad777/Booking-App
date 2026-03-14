import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/booking_model.dart';
import '../../models/hotel_model.dart';
import '../../animations/fade_slide.dart';
import '../../widgets/section_header.dart';
import '../../widgets/grad_button.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  int _tabIdx = 0;

  late final List<BookingModel> _all = buildDummyBookings(kHotels);

  List<BookingModel> get _filtered {
    switch (_tabIdx) {
      case 0: return _all.where((b) => b.status.isUpcoming).toList();
      case 1: return _all.where((b) => b.status.isCompleted).toList();
      case 2: return _all.where((b) => b.status.isCancelled).toList();
      default: return _all;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
                child: FadeSlide(
                  child: Text('My Bookings',
                      style: kTs(size: 30, weight: FontWeight.w900)),
                ),
              ),
              FadeSlide(
                delay: const Duration(milliseconds: 60),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: kCard,
                      borderRadius: kBRmd,
                      border: Border.all(color: kBorder, width: 0.8),
                    ),
                    child: Row(
                      children: ['Upcoming', 'Completed', 'Cancelled']
                          .asMap()
                          .entries
                          .map((e) {
                        final sel = e.key == _tabIdx;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _tabIdx = e.key),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              margin: const EdgeInsets.all(3.5),
                              decoration: BoxDecoration(
                                color: sel
                                    ? kBlue
                                    : const Color(0x00000000),
                                borderRadius: kBRxs,
                              ),
                              child: Center(
                                child: Text(
                                  e.value,
                                  style: kTs(
                                    size: 11.5,
                                    color: sel ? kText : kTextDim,
                                    weight: sel
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _filtered.isEmpty
                    ? EmptyState(
                  assetPath:
                  'assets/images/illustrations/empty_bookings.png',
                  title: 'No bookings yet',
                  subtitle:
                  'Your upcoming trips will appear here',
                )
                    : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 110),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _filtered.length,
                  itemBuilder: (_, i) => _BookingCard(
                    booking: _filtered[i],
                    index: i,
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

class _BookingCard extends StatelessWidget {
  final BookingModel booking;
  final int index;
  const _BookingCard({required this.booking, required this.index});

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final h = b.hotel;
    final up = b.status.isUpcoming;

    return FadeSlide(
      delay: Duration(milliseconds: index * 60),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: kCardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: h.accent.withOpacity(0.13),
                    borderRadius: kBRmd,
                    border: Border.all(color: h.accent.withOpacity(0.25)),
                  ),
                  child: Center(
                    child: Text(h.emoji,
                        style: const TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(h.name,
                          style: kTs(size: 15, weight: FontWeight.w700),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(CupertinoIcons.location_fill,
                              size: 10, color: kTextDim),
                          const SizedBox(width: 3),
                          Text(h.fullLocation,
                              style: kBodySM),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: b.status.bgColor,
                    borderRadius: kBRxs,
                    border: Border.all(color: b.status.borderColor),
                  ),
                  child: Text(
                    b.status.label,
                    style: kTs(
                        size: 11,
                        color: b.status.color,
                        weight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(height: 0.5, color: kBorder),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                    child: _infoCol('Check In', b.checkInDisplay,
                        CupertinoIcons.calendar)),
                Container(width: 0.5, height: 32, color: kBorder),
                Expanded(
                    child: _infoCol('Check Out', b.checkOutDisplay,
                        CupertinoIcons.calendar_badge_minus)),
                Container(width: 0.5, height: 32, color: kBorder),
                Expanded(
                    child: _infoCol('Total', b.totalLabel,
                        CupertinoIcons.creditcard_fill)),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlineButton(
                    label: 'Details',
                    onTap: () {},
                    height: 38,
                  ),
                ),
                if (up) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: GradButton(
                      label: 'Manage',
                      colors: const [kBlue, kTeal],
                      height: 38,
                      radius: 11,
                      onTap: () {},
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCol(String label, String val, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 13, color: kBlue),
        const SizedBox(height: 4),
        Text(label, style: kTs(size: 9.5, color: kTextDim)),
        const SizedBox(height: 2),
        Text(val,
            style: kTs(size: 11, weight: FontWeight.w700),
            textAlign: TextAlign.center),
      ],
    );
  }
}