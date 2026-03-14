import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';

class MapPlaceholder extends StatelessWidget {
  final String locationLabel;
  final Color accentColor;
  final double height;

  const MapPlaceholder({
    super.key,
    required this.locationLabel,
    required this.accentColor,
    this.height = 150,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: kBRlg,
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/map/map_placeholder.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: kCard,
                child: CustomPaint(painter: _GridPainter()),
              ),
            ),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: kBg.withOpacity(0.88),
                  borderRadius: kBRsm,
                  border: Border.all(
                      color: accentColor.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/map/map_pin_hotel.png',
                      width: 18,
                      height: 22,
                      errorBuilder: (_, __, ___) => Icon(
                        CupertinoIcons.location_fill,
                        color: accentColor,
                        size: 14,
                      ),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      locationLabel,
                      style: kTs(
                        size: 13,
                        color: accentColor,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = kBorder.withOpacity(0.6)
      ..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 36) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += 36) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}