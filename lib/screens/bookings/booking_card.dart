import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/booking_model.dart';
import '../../widgets/grad_button.dart';

class BookingCard extends StatefulWidget {
  final BookingModel booking;
  final int index;
  final VoidCallback? onDetails;
  final VoidCallback? onManage;

  const BookingCard({
    super.key,
    required this.booking,
    required this.index,
    this.onDetails,
    this.onManage,
  });

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class _BookingCardState extends State<BookingCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 480));
    _opacity = Tween(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _slide = Tween(begin: const Offset(0, 0.07), end: Offset.zero).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: widget.index * 65), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final h = b.hotel;

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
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
                        Row(children: [
                          Icon(CupertinoIcons.location_fill,
                              size: 10, color: kTextDim),
                          const SizedBox(width: 3),
                          Text(h.fullLocation, style: kBodySM),
                        ]),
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
                        CupertinoIcons.calendar),
                  ),
                  Container(width: 0.5, height: 32, color: kBorder),
                  Expanded(
                    child: _infoCol('Check Out', b.checkOutDisplay,
                        CupertinoIcons.calendar_badge_minus),
                  ),
                  Container(width: 0.5, height: 32, color: kBorder),
                  Expanded(
                    child: _infoCol('Total', b.totalLabel,
                        CupertinoIcons.creditcard_fill),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlineButton(
                      label: 'Details',
                      onTap: widget.onDetails ?? () {},
                      height: 38,
                    ),
                  ),
                  if (b.status.isUpcoming) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: GradButton(
                        label: 'Manage',
                        colors: const [kBlue, kTeal],
                        height: 38,
                        radius: 11,
                        onTap: widget.onManage ?? () {},
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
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