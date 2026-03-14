import 'package:pixel_snap/cupertino.dart';

// =============================================================================
// VOYAGER — parallax_scroll.dart
// Parallax effect on the hotel detail hero image.
// The image scrolls at a fraction of the page scroll speed,
// creating the layered depth feel of premium travel apps.
// =============================================================================

// ─── PARALLAX CONTROLLER ──────────────────────────────────────────────────────
// Wrap your CustomScrollView's controller in ParallaxController.
// Pass it to ParallaxHero and it handles the math.

class ParallaxController {
  final ScrollController scrollController;
  final double rate; // 0.0 = fixed, 1.0 = normal scroll, 0.45 = default

  const ParallaxController({
    required this.scrollController,
    this.rate = 0.45,
  });

  double get offset {
    if (!scrollController.hasClients) return 0;
    return (scrollController.offset * rate).clamp(0, double.infinity);
  }
}

// ─── PARALLAX HERO ────────────────────────────────────────────────────────────
// Drop-in hero container that translates its child as the page scrolls.
// child: the gradient + emoji/image content
// height: visible height of the hero section

class ParallaxHero extends StatefulWidget {
  final Widget child;
  final double height;
  final ScrollController scrollController;
  final double rate;

  const ParallaxHero({
    super.key,
    required this.child,
    required this.height,
    required this.scrollController,
    this.rate = 0.42,
  });

  @override
  State<ParallaxHero> createState() => _ParallaxHeroState();
}

class _ParallaxHeroState extends State<ParallaxHero> {
  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  double get _offset {
    if (!widget.scrollController.hasClients) return 0;
    return (widget.scrollController.offset * widget.rate)
        .clamp(0.0, widget.height * widget.rate);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: ClipRect(
        child: Transform.translate(
          offset: Offset(0, -_offset),
          child: SizedBox(
            // Taller than visible height so parallax doesn't reveal whitespace
            height: widget.height + widget.height * widget.rate,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

// ─── COLLAPSING HEADER OPACITY ─────────────────────────────────────────────────
// Fades a widget in as the user scrolls past a threshold.
// Used to fade in the title on the detail screen appbar.

class CollapsingHeaderValue extends StatefulWidget {
  final ScrollController scrollController;
  final double startFadeAt;  // scroll offset where fade begins
  final double endFadeAt;    // scroll offset where fully opaque
  final Widget Function(double opacity) builder;

  const CollapsingHeaderValue({
    super.key,
    required this.scrollController,
    required this.startFadeAt,
    required this.endFadeAt,
    required this.builder,
  });

  @override
  State<CollapsingHeaderValue> createState() =>
      _CollapsingHeaderValueState();
}

class _CollapsingHeaderValueState extends State<CollapsingHeaderValue> {
  double _opacity = 0;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_update);
  }

  void _update() {
    if (!mounted) return;
    final offset = widget.scrollController.offset;
    final raw = (offset - widget.startFadeAt) /
        (widget.endFadeAt - widget.startFadeAt);
    setState(() => _opacity = raw.clamp(0.0, 1.0));
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_update);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_opacity);
}

// ─── SCROLL FADE ITEM ─────────────────────────────────────────────────────────
// Fades in a list item based on its position in a scroll view.
// Lower-tech than a full ScrollController listener — just uses
// an AnimatedOpacity triggered when the widget first builds.

class ScrollRevealItem extends StatefulWidget {
  final Widget child;
  final int index;           // list position — used for stagger calc
  final int staggerMs;       // ms between each item's reveal

  const ScrollRevealItem({
    super.key,
    required this.child,
    required this.index,
    this.staggerMs = 60,
  });

  @override
  State<ScrollRevealItem> createState() => _ScrollRevealItemState();
}

class _ScrollRevealItemState extends State<ScrollRevealItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 480));
    _opacity = Tween(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _slide = Tween(begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    final delay = Duration(milliseconds: widget.index * widget.staggerMs);
    Future.delayed(delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}