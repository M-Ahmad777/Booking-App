import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart'; // for colors, kBRxl, kBRxs, kText
import '../../core/constants.dart' as constants; // for kBannerHeight
import '../../models/category_model.dart' as categoryModel; // for kBanners

class BannerCarousel extends StatefulWidget {
  const BannerCarousel({super.key});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  final _ctrl = PageController(viewportFraction: 0.88);
  int _idx = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 26),
        SizedBox(
          height: constants.kBannerHeight, // fixed
          child: PageView.builder(
            controller: _ctrl,
            onPageChanged: (i) => setState(() => _idx = i),
            itemCount: categoryModel.kBanners.length,
            itemBuilder: (_, i) {
              final b = categoryModel.kBanners[i];
              return AnimatedScale(
                scale: i == _idx ? 1.0 : 0.95,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: kBRxl,
                    boxShadow: [
                      BoxShadow(
                        color: b.accent.withOpacity(0.28),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        b.assetPath,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(decoration: BoxDecoration(gradient: b.gradient)),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              b.gradColors.first.withOpacity(0.75),
                              b.gradColors.last.withOpacity(0.28),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: b.accent.withOpacity(0.22),
                                borderRadius: kBRxs,
                                border: Border.all(
                                  color: b.accent.withOpacity(0.40),
                                  width: 0.7,
                                ),
                              ),
                              child: Text(
                                b.tag,
                                style: kTs(size: 11, weight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(b.title, style: kTs(size: 20, weight: FontWeight.w900)),
                            const SizedBox(height: 5),
                            Text(
                              b.subtitle,
                              style: kTs(
                                size: 12.5,
                                color: kText.withOpacity(0.78),
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 18,
                        bottom: 18,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0x22FFFFFF),
                            border: Border.all(color: const Color(0x33FFFFFF), width: 0.8),
                          ),
                          child: const Icon(CupertinoIcons.arrow_right,
                              color: CupertinoColors.white, size: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(categoryModel.kBanners.length, (i) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _idx ? 22 : 6,
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: i == _idx ? kBlue : kBorder,
              ),
            );
          }),
        ),
      ],
    );
  }
}