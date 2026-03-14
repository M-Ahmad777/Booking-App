import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/booking_model.dart';
import '../../animations/fade_slide.dart';
import '../../animations/float_animation.dart';
import '../../widgets/grad_button.dart';
import '../main/main_tab_screen.dart';

class ConfirmationScreen extends StatelessWidget {
  final BookingModel booking;
  const ConfirmationScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final h = b.hotel;

    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              children: [
                const SizedBox(height: 20),
                ScaleFade(
                  duration: const Duration(milliseconds: 700),
                  child: FloatAnimation.gentle(
                    child: Image.asset(
                      'assets/images/illustrations/booking_success.png',
                      width: 220,
                      height: 220,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Text(
                        '🎉',
                        style: TextStyle(fontSize: 90),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                FadeSlide(
                  delay: const Duration(milliseconds: 300),
                  child: Column(
                    children: [
                      ShaderMask(
                        shaderCallback: (r) => kPrimaryGrad.createShader(r),
                        child: Text(
                          'Booking Confirmed!',
                          style: kTs(size: 28, weight: FontWeight.w900),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Your adventure is all set. Get ready for an\nunforgettable experience.',
                        style: kBodyMD,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                FadeSlide(
                  delay: const Duration(milliseconds: 420),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: kCardDecoration(
                      border: Border.all(
                        color: h.accent.withOpacity(0.30),
                        width: 0.9,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: h.accent.withOpacity(0.14),
                                borderRadius: kBRmd,
                                border: Border.all(
                                    color: h.accent.withOpacity(0.25)),
                              ),
                              child: Center(
                                child: Text(h.emoji,
                                    style: const TextStyle(fontSize: 24)),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(h.name,
                                      style: kTs(
                                          size: 15.5,
                                          weight: FontWeight.w700),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 3),
                                  Text(h.fullLocation,
                                      style: kBodySM),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(height: 0.5, color: kBorder),
                        const SizedBox(height: 16),
                        _infoRow('Booking ID', b.id),
                        const SizedBox(height: 10),
                        _infoRow('Check In', b.checkInDisplay),
                        const SizedBox(height: 10),
                        _infoRow('Check Out', b.checkOutDisplay),
                        const SizedBox(height: 10),
                        _infoRow('Guests', b.guestsLabel),
                        const SizedBox(height: 10),
                        _infoRow('Room', b.roomType),
                        const SizedBox(height: 14),
                        Container(height: 0.5, color: kBorder),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total Paid',
                                style: kTs(
                                    size: 15, weight: FontWeight.w700)),
                            Text(
                              b.totalLabel,
                              style: kTs(
                                size: 20,
                                weight: FontWeight.w900,
                                color: h.accent,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                FadeSlide(
                  delay: const Duration(milliseconds: 540),
                  child: GradButton(
                    label: 'Back to Home',
                    colors: const [kBlue, kTeal],
                    onTap: () => Navigator.of(context).pushAndRemoveUntil(
                      CupertinoPageRoute(
                          builder: (_) => const MainTabScreen()),
                          (_) => false,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: kBodySM),
        Text(val, style: kTs(size: 13.5, weight: FontWeight.w600)),
      ],
    );
  }
}