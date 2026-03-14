import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';

import '../../models/hotel_model.dart';
import '../../models/booking_model.dart';
import '../../animations/fade_slide.dart';
import '../../widgets/grad_button.dart';
import 'confirmation_screen.dart';

class PaymentScreen extends StatefulWidget {
  final HotelModel hotel;
  final BookingDraft draft;

  const PaymentScreen({super.key, required this.hotel, required this.draft});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selected = PaymentMethod.visa;
  bool _loading = false;

  final _methods = [
    PaymentMethod.visa,
    PaymentMethod.mastercard,
    PaymentMethod.paypal,
  ];

  HotelModel get h => widget.hotel;
  BookingDraft get d => widget.draft;

  double get total => h.grandTotal(d.nights);

  void _pay() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1800));
    if (!mounted) return;
    setState(() => _loading = false);
    d.paymentMethod = _selected;
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute(
        builder: (_) => ConfirmationScreen(
          booking: d.toModel(
            id: 'BK-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
            hotel: h,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Container(
        // ✅ Use gradient without const
        decoration: BoxDecoration(gradient: kBgGrad),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: kCard,
                                borderRadius: kBRsm,
                                border: Border.all(color: kBorder),
                              ),
                              child: const Icon(
                                  CupertinoIcons.arrow_left,
                                  size: 17,
                                  color: kText),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Text('Payment', style: kHeadingMD),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: FadeSlide(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order Summary', style: kHeadingSM),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: kCardDecoration(),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(h.emoji,
                                          style: const TextStyle(fontSize: 28)),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              h.name,
                                              style: kTs(
                                                  size: 14.5, weight: FontWeight.w700),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              '${d.nights} nights · ${d.totalGuests} guests',
                                              style: kBodySM,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  Container(height: 0.5, color: kBorder),
                                  const SizedBox(height: 12),
                                  _row('Subtotal', '\$${h.subtotal(d.nights).toInt()}'),
                                  const SizedBox(height: 7),
                                  _row('Taxes (12%)', '\$${h.taxAmount(d.nights).toStringAsFixed(2)}'),
                                  const SizedBox(height: 12),
                                  Container(height: 0.5, color: kBorder),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Total', style: kTs(size: 16, weight: FontWeight.w700)),
                                      Text(
                                        '\$${total.toStringAsFixed(2)}',
                                        style: kTs(size: 20, weight: FontWeight.w900, color: h.accent),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: FadeSlide(
                      delay: const Duration(milliseconds: 80),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Payment Method', style: kHeadingSM),
                            const SizedBox(height: 14),
                            ..._methods.map((m) => _methodTile(m)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 130)),
                ],
              ),
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                    child: GradButton(
                      label: 'Pay \$${total.toStringAsFixed(2)}',
                      colors: const [kBlue, kTeal],
                      isLoading: _loading,
                      onTap: _pay,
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

  Widget _methodTile(PaymentMethod m) {
    final sel = m == _selected;
    return GestureDetector(
      onTap: () => setState(() => _selected = m),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: sel ? kBlue.withOpacity(0.10) : kCard,
          borderRadius: kBRmd,
          border: Border.all(
            color: sel ? kBlue.withOpacity(0.55) : kBorder,
            width: sel ? 1.3 : 0.8,
          ),
        ),
        child: Row(
          children: [
            Image.asset(
              m.assetPath,
              width: 48,
              height: 30,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                width: 48,
                height: 30,
                decoration: BoxDecoration(
                  color: kCardHigh,
                  borderRadius: kBRxs,
                ),
                child: Center(
                  child: Text(
                    m.label,
                    style: kTs(size: 10, weight: FontWeight.w700, color: kTextMid),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Text(m.label,
                style: kTs(size: 15, weight: sel ? FontWeight.w700 : FontWeight.w500)),
            const Spacer(),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: sel ? kBlue : const Color(0x00000000),
                border: Border.all(
                  color: sel ? kBlue : kTextDim,
                  width: 1.5,
                ),
              ),
              child: sel
                  ? const Icon(CupertinoIcons.checkmark_alt,
                  size: 11, color: CupertinoColors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: kBodySM),
        Text(val, style: kLabelMD),
      ],
    );
  }
}