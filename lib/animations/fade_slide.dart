import 'package:pixel_snap/cupertino.dart';
import '../core/theme.dart';

class FadeSlide extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset beginOffset;
  final Curve curve;

  const FadeSlide({
    Key? key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 520),
    this.beginOffset = const Offset(0, 0.08),
    this.curve = Curves.easeOutCubic,
  }) : super(key: key);

  // Named constructors for common directions
  FadeSlide.up({
    Key? key,
    required Widget child,
    Duration delay = Duration.zero,
    Duration duration = const Duration(milliseconds: 520),
  }) : this(
    key: key,
    child: child,
    delay: delay,
    duration: duration,
    beginOffset: const Offset(0, 0.10),
  );

  FadeSlide.down({
    Key? key,
    required Widget child,
    Duration delay = Duration.zero,
  }) : this(
    key: key,
    child: child,
    delay: delay,
    beginOffset: const Offset(0, -0.08),
  );

  FadeSlide.left({
    Key? key,
    required Widget child,
    Duration delay = Duration.zero,
  }) : this(
    key: key,
    child: child,
    delay: delay,
    beginOffset: const Offset(0.12, 0),
  );

  @override
  State<FadeSlide> createState() => _FadeSlideState();
}

class _FadeSlideState extends State<FadeSlide>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _opacity = Tween(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: widget.curve));
    _slide = Tween(begin: widget.beginOffset, end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: widget.curve));

    if (widget.delay == Duration.zero) {
      _ctrl.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _ctrl.forward();
      });
    }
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
      child: SlideTransition(
        position: _slide,
        child: widget.child,
      ),
    );
  }
}

class StaggeredList extends StatelessWidget {
  final List<Widget> children;
  final Duration stagger;
  final Duration itemDuration;
  final Offset beginOffset;
  final EdgeInsetsGeometry? padding;
  final bool scrollable;

  const StaggeredList({
    Key? key,
    required this.children,
    this.stagger = const Duration(milliseconds: 55),
    this.itemDuration = const Duration(milliseconds: 480),
    this.beginOffset = const Offset(0, 0.07),
    this.padding,
    this.scrollable = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final staggered = children.asMap().entries.map((e) {
      return FadeSlide(
        delay: stagger * e.key,
        duration: itemDuration,
        beginOffset: beginOffset,
        child: e.value,
      );
    }).toList();

    if (scrollable) {
      return ListView(
        padding: padding,
        physics: const BouncingScrollPhysics(),
        children: staggered,
      );
    }
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: staggered,
      ),
    );
  }
}

class ScaleFade extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double beginScale;

  const ScaleFade({
    Key? key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
    this.beginScale = 0.6,
  }) : super(key: key);

  @override
  State<ScaleFade> createState() => _ScaleFadeState();
}

class _ScaleFadeState extends State<ScaleFade>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _opacity = Tween(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _ctrl, curve: const Interval(0, 0.6)));
    _scale = Tween(begin: widget.beginScale, end: 1.0).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));

    Future.delayed(widget.delay, () {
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
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}

class AnimatedCounter extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration duration;

  const AnimatedCounter({
    Key? key,
    required this.text,
    required this.style,
    this.duration = const Duration(milliseconds: 280),
  }) : super(key: key);

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;
  String _displayed = '';

  @override
  void initState() {
    super.initState();
    _displayed = widget.text;
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _opacity = Tween(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _slide = Tween(begin: const Offset(0, -0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.value = 1.0;
  }

  @override
  void didUpdateWidget(AnimatedCounter old) {
    super.didUpdateWidget(old);
    if (old.text != widget.text) {
      _ctrl.forward(from: 0).then((_) {
        if (mounted) setState(() => _displayed = widget.text);
      });
    }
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
      child: SlideTransition(
        position: _slide,
        child: Text(_displayed, style: widget.style),
      ),
    );
  }
}

class PulseWidget extends StatefulWidget {
  final Widget child;
  final double minScale;
  final double maxScale;
  final Duration duration;

  const PulseWidget({
    Key? key,
    required this.child,
    this.minScale = 0.97,
    this.maxScale = 1.03,
    this.duration = const Duration(milliseconds: 1800),
  }) : super(key: key);

  @override
  State<PulseWidget> createState() => _PulseWidgetState();
}

class _PulseWidgetState extends State<PulseWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
    _scale = Tween(begin: widget.minScale, end: widget.maxScale)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ScaleTransition(scale: _scale, child: widget.child);
}