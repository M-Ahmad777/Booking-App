import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../animations/fade_slide.dart';

class PriceSummary extends StatelessWidget {
  final double pricePerNight;
  final int nights;
  final Color accentColor;

  const PriceSummary({
    super.key,
    required this.pricePerNight,
    required this.nights,
    required this.accentColor,
  });

  double get _sub   => pricePerNight * nights;
  double get _tax   => _sub * 0.12;
  double get _total => _sub + _tax;

  @override
  Widget build(BuildContext context) {
    return AnimatedCounter(
      key: ValueKey('$nights'),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: kCardDecoration(),
        child: Column(
          children: [
            _row('\$${pricePerNight.toInt()} × $nights nights',
                '\$${_sub.toInt()}'),
            const SizedBox(height: 10),
            _row('Taxes & fees (12%)',
                '\$${_tax.toStringAsFixed(2)}'),
            const SizedBox(height: 14),
            Container(height: 0.5, color: kBorder),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total',
                    style: kTs(size: 16, weight: FontWeight.w700)),
                Text(
                  '\$${_total.toStringAsFixed(2)}',
                  style: kTs(
                      size: 20,
                      weight: FontWeight.w900,
                      color: accentColor),
                ),
              ],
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

class AnimatedCounter extends StatelessWidget {
  final Widget child;
  const AnimatedCounter({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, -0.08),
            end: Offset.zero,
          ).animate(anim),
          child: child,
        ),
      ),
      child: child,
    );
  }
}