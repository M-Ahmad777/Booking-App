import 'dart:ui';
import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../models/category_model.dart';
import '../../animations/float_animation.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/grad_button.dart';
import '../main/main_tab_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final _pageCtrl = PageController();
  int _current = 0;

  late AnimationController _floatCtrl;
  late Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _floatAnim = Tween(begin: -14.0, end: 14.0).animate(
      CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _floatCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_current < kOnboardingSlides.length - 1) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _goMain();
    }
  }

  void _goMain() {
    Navigator.of(context).pushReplacement(
      CupertinoPageRoute(builder: (_) => const MainTabScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: kOnboardingSlides.length,
            itemBuilder: (_, i) =>
                _Slide(slide: kOnboardingSlides[i], floatAnim: _floatAnim),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 44),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(kOnboardingSlides.length, (i) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 320),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _current ? 28 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: i == _current
                                ? kOnboardingSlides[_current].accent
                                : kTextDim,
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 36),
                    GradButton(
                      label: _current == kOnboardingSlides.length - 1
                          ? 'Start Exploring  →'
                          : 'Continue  →',
                      colors: [
                        kOnboardingSlides[_current].accent,
                        kOnboardingSlides[_current].gradColors[1],
                      ],
                      onTap: _next,
                    ),
                    if (_current < kOnboardingSlides.length - 1) ...[
                      const SizedBox(height: 10),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        onPressed: _goMain,
                        child: Text('Skip', style: kTs(color: kTextDim, size: 14)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final OnboardingSlideData slide;
  final Animation<double> floatAnim;

  const _Slide({required this.slide, required this.floatAnim});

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
                      gradient: RadialGradient(
                        colors: [
                          slide.accent.withOpacity(0.13),
                          const Color(0x00000000),
                        ],
                      ),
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
                      gradient: RadialGradient(
                        colors: [
                          slide.accent.withOpacity(0.20),
                          slide.gradColors[1].withOpacity(0.06),
                        ],
                      ),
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
                        label: slide.chip1,
                        accentColor: slide.accent,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 72,
                    left: size.width * 0.06,
                    child: OrbitChip(
                      invertPhase: true,
                      child: GlassChip(
                        label: slide.chip2,
                        accentColor: slide.gradColors[1],
                      ),
                    ),
                  ),
                  Positioned(
                    top: size.width * 0.30,
                    left: size.width * 0.03,
                    child: OrbitChip(
                      amplitude: 6,
                      child: GlassChip(
                        label: slide.chip3,
                        accentColor: slide.accent,
                      ),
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
                        style: kTs(size: 38, weight: FontWeight.w900, height: 1.15),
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