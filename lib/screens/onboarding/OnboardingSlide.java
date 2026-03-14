import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/category_model.dart';
import '../../animations/float_animation.dart';
import '../../widgets/glass_card.dart';

class OnboardingSlide extends StatelessWidget {
  final OnboardingSlideData slide;
  final Animation<double> floatAnim;

  const OnboardingSlide({
    super.key,
    required this.slide,
    required this.floatAnim,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: slide.gradColors,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: size.width * 0.74,
                    height: size.width * 0.74,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        slide.accent.withOpacity(0.13),
                        const Color(0x00000000),
                      ]),
                      border: Border.all(
                        color: slide.accent.withOpacity(0.16),
                        width: 1,
                      ),
                    ),
                  ),
                  Container(
                    width: size.width * 0.52,
                    height: size.width * 0.52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        slide.accent.withOpacity(0.20),
                        slide.gradColors[1].withOpacity(0.06),
                      ]),
                      border: Border.all(
                        color: slide.accent.withOpacity(0.26),
                        width: 0.8,
                      ),
                    ),
                  ),
                  AnimatedBuilder(
                    animation: floatAnim,
                    builder: (_, child) => Transform.translate(
                      offset: Offset(0, floatAnim.value),
                      child: child,
                    ),
                    child: Image.asset(
                      slide.assetPath,
                      width: size.width * 0.58,
                      height: size.width * 0.58,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Text(
                        '✈',
                        style: TextStyle(fontSize: size.width * 0.22),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 52,
                    right: size.width * 0.08,
                    child: OrbitChip(
                      child: GlassChip(
                          label: slide.chip1, accentColor: slide.accent),
                    ),
                  ),
                  Positioned(
                    bottom: 72,
                    left: size.width * 0.06,
                    child: OrbitChip(
                      invertPhase: true,
                      child: GlassChip(
                          label: slide.chip2,
                          accentColor: slide.gradColors[1]),
                    ),
                  ),
                  Positioned(
                    top: size.width * 0.30,
                    left: size.width * 0.03,
                    child: OrbitChip(
                      amplitude: 6,
                      child: GlassChip(
                          label: slide.chip3, accentColor: slide.accent),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 128),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ShaderMask(
                      shaderCallback: (r) => LinearGradient(
                        colors: [kText, slide.accent],
                      ).createShader(r),
                      child: Text(
                        slide.title,
                        style:
                            kTs(size: 38, weight: FontWeight.w900, height: 1.15),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      slide.subtitle,
                      style: kTs(color: kTextMid, size: 15.5, height: 1.65),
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