import 'dart:ui';
import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';
import '../core/constants.dart';

// =============================================================================
// VOYAGER — nav_bar.dart
// Custom floating glassmorphism bottom navigation bar.
// CupertinoTabScaffold uses this via tabBar: CupertinoTabBar.
// The premium animated dot indicator slides between tabs.
// =============================================================================

// ─── TAB BAR ─────────────────────────────────────────────────────────────────
// Drop-in replacement for CupertinoTabBar — same API, premium look.

class VoyagerTabBar extends StatelessWidget implements ObstructingPreferredSizeWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    _TabItem(icon: CupertinoIcons.house_fill,           label: 'Home'),
    _TabItem(icon: CupertinoIcons.search,               label: 'Explore'),
    _TabItem(icon: CupertinoIcons.bookmark_fill,        label: 'Bookings'),
    _TabItem(icon: CupertinoIcons.person_crop_circle_fill, label: 'Profile'),
  ];

  const VoyagerTabBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kBottomNavHeight);

  @override
  bool shouldFullyObstruct(BuildContext context) => false;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          height: kBottomNavHeight + MediaQuery.of(context).padding.bottom,
          decoration: BoxDecoration(
            color: kSurface.withOpacity(0.88),
            border: const Border(
              top: BorderSide(color: kBorder, width: 0.5),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: List.generate(_items.length, (i) {
                final item   = _items[i];
                final active = i == currentIndex;
                return Expanded(
                  child: _NavTab(
                    item: item,
                    active: active,
                    onTap: () => onTap(i),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem {
  final IconData icon;
  final String label;
  const _TabItem({required this.icon, required this.label});
}

class _NavTab extends StatefulWidget {
  final _TabItem item;
  final bool active;
  final VoidCallback onTap;

  const _NavTab({
    required this.item,
    required this.active,
    required this.onTap,
  });

  @override
  State<_NavTab> createState() => _NavTabState();
}

class _NavTabState extends State<_NavTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 160));
    _scale = Tween(begin: 1.0, end: 0.82)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.active;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Pill indicator + icon
            AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeInOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: active ? kBlue.withOpacity(0.16) : const Color(0x00000000),
                borderRadius: kBRsm,
              ),
              child: Icon(
                widget.item.icon,
                color: active ? kBlue : kTextDim,
                size: 22,
              ),
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: kTs(
                size: 10,
                color: active ? kBlue : kTextDim,
                weight: active ? FontWeight.w700 : FontWeight.w500,
              ),
              child: Text(widget.item.label),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── FLOATING BACK BUTTON ROW ────────────────────────────────────────────────
// Top navigation row for push screens (detail, booking, etc.)

class HeroNavRow extends StatelessWidget {
  final VoidCallback onBack;
  final List<Widget>? actions;

  const HeroNavRow({
    super.key,
    required this.onBack,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(children: [
          _GlassBtn(
            icon: CupertinoIcons.arrow_left,
            onTap: onBack,
          ),
          const Spacer(),
          if (actions != null)
            ...actions!.map((a) => Padding(
              padding: const EdgeInsets.only(left: 8),
              child: a,
            )),
        ]),
      ),
    );
  }
}

class _GlassBtn extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;

  const _GlassBtn({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  State<_GlassBtn> createState() => _GlassBtnState();
}

class _GlassBtnState extends State<_GlassBtn>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
    _scale = Tween(begin: 1.0, end: 0.88)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: kGlassDark,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: kGlassBorder, width: 0.8),
              ),
              child: Icon(
                widget.icon,
                color: widget.iconColor ?? kText,
                size: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Expose GlassNavBtn alias so detail screen can import it cleanly
typedef GlassNavBtn = _GlassBtn;