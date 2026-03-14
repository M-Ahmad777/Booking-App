import 'package:pixel_snap/cupertino.dart';

class FloatAnimation extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration period;
  final Duration startDelay;
  final Curve curve;

  const FloatAnimation({
    Key? key,
    required this.child,
    this.amplitude = 14.0,
    this.period = const Duration(milliseconds: 2200),
    this.startDelay = Duration.zero,
    this.curve = Curves.easeInOut,
  }) : super(key: key);

  FloatAnimation.gentle({
    Key? key,
    required Widget child,
    Duration startDelay = Duration.zero,
  }) : this(
    key: key,
    child: child,
    amplitude: 7.0,
    period: const Duration(milliseconds: 2800),
    startDelay: startDelay,
  );

  FloatAnimation.fast({
    Key? key,
    required Widget child,
  }) : this(
    key: key,
    child: child,
    amplitude: 10.0,
    period: const Duration(milliseconds: 1400),
  );

  @override
  State<FloatAnimation> createState() => _FloatAnimationState();
}

class _FloatAnimationState extends State<FloatAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _offset;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.period);
    _offset = Tween(begin: -widget.amplitude, end: widget.amplitude)
        .animate(CurvedAnimation(parent: _ctrl, curve: widget.curve));

    if (widget.startDelay == Duration.zero) {
      _ctrl.repeat(reverse: true);
      _started = true;
    } else {
      Future.delayed(widget.startDelay, () {
        if (mounted) {
          _ctrl.repeat(reverse: true);
          setState(() => _started = true);
        }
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
    if (!_started) return widget.child;
    return AnimatedBuilder(
      animation: _offset,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _offset.value),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class OrbitChip extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration period;
  final bool invertPhase;

  const OrbitChip({
    Key? key,
    required this.child,
    this.amplitude = 8.0,
    this.period = const Duration(milliseconds: 2600),
    this.invertPhase = false,
  }) : super(key: key);

  @override
  State<OrbitChip> createState() => _OrbitChipState();
}

class _OrbitChipState extends State<OrbitChip>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _offset;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.period)
      ..repeat(reverse: true);
    final begin = widget.invertPhase ? widget.amplitude : -widget.amplitude;
    final end = widget.invertPhase ? -widget.amplitude : widget.amplitude;
    _offset = Tween(begin: begin, end: end)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offset,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _offset.value),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class ShimmerBox extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? radius;

  const ShimmerBox({
    Key? key,
    required this.width,
    required this.height,
    this.radius,
  }) : super(key: key);

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat();
    _shimmer = Tween(begin: -1.0, end: 2.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: widget.radius,
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [
              (_shimmer.value - 0.3).clamp(0.0, 1.0),
              _shimmer.value.clamp(0.0, 1.0),
              (_shimmer.value + 0.3).clamp(0.0, 1.0),
            ],
            colors: const [
              Color(0xFF171C38),
              Color(0xFF222848),
              Color(0xFF171C38),
            ],
          ),
        ),
      ),
    );
  }
}

class AmbientBlob extends StatelessWidget {
  final double size;
  final Color color;

  const AmbientBlob({Key? key, required this.size, required this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, const Color(0x00000000)],
        ),
      ),
    );
  }
}