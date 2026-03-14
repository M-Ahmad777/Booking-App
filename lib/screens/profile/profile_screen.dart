import 'package:pixel_snap/cupertino.dart';
import '../../core/theme.dart';
import '../../core/constants.dart';
import '../../models/user_model.dart' as models; // <-- prefixed to fix ambiguity
import '../../animations/fade_slide.dart';
import '../../widgets/grad_button.dart';
import '../../widgets/section_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final u = models.kDummyUser; // <-- prefixed
    return CupertinoPageScaffold(
      child: Container(
        decoration: const BoxDecoration(gradient: kBgGrad),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 110),
            child: Column(
              children: [
                _profileHeader(u),
                const SizedBox(height: 18),
                _statsRow(u),
                const SizedBox(height: 22),
                _menuSection('Account', kAccountMenu),
                const SizedBox(height: 14),
                _menuSection('Preferences', kPreferencesMenu),
                const SizedBox(height: 14),
                _menuSection('Support', kSupportMenu),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: kBRmd,
                        border: Border.all(
                            color: kCoral.withOpacity(0.40)),
                      ),
                      child: Center(
                        child: Text(
                          'Sign Out',
                          style: kTs(
                              size: 15.5,
                              color: kCoral,
                              weight: FontWeight.w700),
                        ),
                      ),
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

  Widget _profileHeader(models.UserModel u) { // <-- prefixed
    return FadeSlide(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(24, 18, 24, 0),
            height: 110,
            decoration: BoxDecoration(
              borderRadius: kBRxl,
              border: Border.all(
                  color: kBlue.withOpacity(0.25)),
            ),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/profile/profile_banner.png',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF0D2665), Color(0xFF1A4A9A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: -32,
            left: 40,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Stack(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: kPrimaryGrad,
                        border: Border.all(color: kBg, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: kBlue.withOpacity(0.40),
                            blurRadius: 16,
                          )
                        ],
                      ),
                      child: Center(
                        child: Text(
                          u.initials,
                          style:
                          kTs(size: 24, weight: FontWeight.w900),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 3,
                      right: 3,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: kGreen,
                          shape: BoxShape.circle,
                          border:
                          Border.all(color: kBg, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(u.fullName,
                          style:
                          kTs(size: 17, weight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: u.loyaltyTier.bgColor,
                          borderRadius: kBRxs,
                          border: Border.all(
                              color: u.loyaltyTier.color
                                  .withOpacity(0.3)),
                        ),
                        child: Text(
                          u.loyaltyTier.badgeLabel,
                          style: kTs(
                              size: 10.5,
                              color: u.loyaltyTier.color,
                              weight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsRow(models.UserModel u) { // <-- prefixed
    return FadeSlide(
      delay: const Duration(milliseconds: 80),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 40, 24, 0),
        child: Row(
          children: [
            _statCard('${u.tripCount}', 'Trips',
                CupertinoIcons.airplane, kBlue),
            const SizedBox(width: 12),
            _statCard('${u.countriesCount}', 'Countries',
                CupertinoIcons.globe, kTeal),
            const SizedBox(width: 12),
            _statCard('${u.loyaltyPoints}', 'Points',
                CupertinoIcons.star_fill, kGold),
          ],
        ),
      ),
    );
  }

  Widget _statCard(
      String val, String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: kCardDecoration(),
        child: Column(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(height: 7),
            Text(val,
                style: kTs(
                    size: 19, weight: FontWeight.w800, color: color)),
            const SizedBox(height: 2),
            Text(label, style: kCaption),
          ],
        ),
      ),
    );
  }

  Widget _menuSection(String title, List<MenuItemData> items) {
    return FadeSlide(
      delay: const Duration(milliseconds: 100),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OverlineLabel(label: title, padding: const EdgeInsets.only(left: 4, bottom: 10)),
            Container(
              decoration: kCardDecoration(),
              child: Column(
                children: items.asMap().entries.map((e) {
                  final i = e.key;
                  final item = e.value;
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 13),
                          child: Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: item.color.withOpacity(0.13),
                                  borderRadius: kBRxs,
                                ),
                                child: Icon(item.icon,
                                    color: item.color, size: 16),
                              ),
                              const SizedBox(width: 13),
                              Expanded(
                                child: Text(item.label,
                                    style: kTs(size: 14.5)),
                              ),
                              const Icon(
                                  CupertinoIcons.chevron_right,
                                  color: kTextDim,
                                  size: 13),
                            ],
                          ),
                        ),
                      ),
                      if (i < items.length - 1)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16),
                          child: Container(
                              height: 0.5, color: kBorder),
                        ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}