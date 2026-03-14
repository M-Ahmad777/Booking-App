import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../animations/float_animation.dart';
import '../../animations/fade_slide.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<double> _scale;
  late Animation<double> _logoY;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    );

    _opacity = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.55),
    );

    _scale = Tween(begin: 0.62, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.72, curve: Curves.elasticOut),
      ),
    );

    _logoY = Tween(begin: 28.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _ctrl.forward();

    Future.delayed(const Duration(milliseconds: 2700), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        CupertinoPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad),
        child: Stack(
          children: [
            Positioned(
              top: -130,
              right: -100,
              child: AmbientBlob(size: 360, color: kBlue.withOpacity(0.20)),
            ),
            Positioned(
              bottom: -90,
              left: -80,
              child: AmbientBlob(size: 280, color: kTeal.withOpacity(0.14)),
            ),
            Positioned(
              top: size.height * 0.44,
              right: -55,
              child: AmbientBlob(size: 190, color: kPurple.withOpacity(0.10)),
            ),

            Center(
              child: AnimatedBuilder(
                animation: _ctrl,
                builder: (_, __) {
                  return Opacity(
                    opacity: _opacity.value,
                    child: Transform.translate(
                      offset: Offset(0, _logoY.value),
                      child: ScaleTransition(
                        scale: _scale,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PulseWidget(
                              child: Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  gradient: kPrimaryGrad,
                                  borderRadius: BorderRadius.circular(28),
                                  boxShadow: [
                                    BoxShadow(
                                      color: kBlue.withOpacity(0.55),
                                      blurRadius: 38,
                                      offset: const Offset(0, 16),
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Text('✈', style: TextStyle(fontSize: 42)),
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            ShaderMask(
                              shaderCallback: (r) => kPrimaryGrad.createShader(r),
                              child: Text(
                                'VOYAGER',
                                style: kTs(
                                  size: 30,
                                  weight: FontWeight.w900,
                                  spacing: 9,
                                ),
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              'PREMIUM TRAVEL',
                              style: kTs(
                                size: 11,
                                color: kTextDim,
                                weight: FontWeight.w600,
                                spacing: 4.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Positioned(
              bottom: 68,
              left: 0,
              right: 0,
              child: FadeSlide(
                delay: const Duration(milliseconds: 900),
                child: Center(
                  child: CupertinoActivityIndicator(
                    color: kBlue.withOpacity(0.55),
                    radius: 11,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}