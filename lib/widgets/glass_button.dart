import 'package:flutter/cupertino.dart';
import '../core/theme.dart';

// =============================================================================
// VOYAGER — grad_button.dart
// Animated gradient CTA button with scale-bounce on press.
// =============================================================================

class GradButton extends StatefulWidget {
  final String label;
  final List<Color> colors;
  final VoidCallback onTap;
  final double height;
  final double radius;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool isLoading;

  const GradButton({
    super.key,
    required this.label,
    required this.colors,
    required this.onTap,
    this.height = 58,
    this.radius = 18,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
  });

  // Named constructors for common use-cases
  const GradButton.primary({
    Key? key,
    required String label,
    required VoidCallback onTap,
    double height = 58,
    bool isLoading = false,
  }) : this(
    key: key,
    label: label,
    colors: const [kBlue, kTeal],
    onTap: onTap,
    height: height,
    isLoading: isLoading,
  );

  const GradButton.coral({
    Key? key,
    required String label,
    required VoidCallback onTap,
    double height = 58,
  }) : this(
    key: key,
    label: label,
    colors: const [kCoral, Color(0xFFFF9A5C)],
    onTap: onTap,
    height: height,
  );

  @override
  State<GradButton> createState() => _GradButtonState();
}

// ─── STATE ────────────────────────────────────────────────────────────────

class _GradButtonState extends State<GradButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween(begin: 1.0, end: 0.962)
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
      onTapUp: (_) {
        _ctrl.reverse();
        if (!widget.isLoading) widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          height: widget.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.colors,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(widget.radius),
            boxShadow: kBtnShadow(widget.colors.first),
          ),
          child: widget.isLoading
              ? const Center(
            child: CupertinoActivityIndicator(color: kText, radius: 11),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leadingIcon != null) ...[
                widget.leadingIcon!,
                const SizedBox(width: 8),
              ],
              Text(widget.label, style: kBtnLabel),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 8),
                widget.trailingIcon!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ─── OUTLINE BUTTON ───────────────────────────────────────────────────────────

class OutlineButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final double height;
  final Color? color;

  const OutlineButton({
    super.key,
    required this.label,
    required this.onTap,
    this.height = 46,
    this.color,
  });

  @override
  State<OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<OutlineButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 110));
    _scale = Tween(begin: 1.0, end: 0.96)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.color ?? kBorder;
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: kBRmd,
            border: Border.all(color: c, width: 0.9),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: kTs(size: 13.5, color: kTextMid, weight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── TEXT LINK BUTTON ────────────────────────────────────────────────────────

class TextLinkButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const TextLinkButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minSize: 0,
      onPressed: onTap,
      child: Text(
        label,
        style: kTs(
          size: 12.5,
          color: color ?? kBlue,
          weight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ─── STEPPER BUTTON ───────────────────────────────────────────────────────────

class StepperButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;

  const StepperButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.enabled = true,
  });

  @override
  State<StepperButton> createState() => _StepperButtonState();
}

class _StepperButtonState extends State<StepperButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 90));
    _scale = Tween(begin: 1.0, end: 0.84)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.enabled;
    return GestureDetector(
      onTapDown: active ? (_) => _ctrl.forward() : null,
      onTapUp: active
          ? (_) { _ctrl.reverse(); widget.onTap(); }
          : null,
      onTapCancel: active ? () => _ctrl.reverse() : null,
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? kBlue.withOpacity(0.16) : kCard,
            border: Border.all(
              color: active ? kBlue.withOpacity(0.40) : kBorder,
              width: 0.9,
            ),
          ),
          child: Icon(
            widget.icon,
            size: 16,
            color: active ? kBlue : kTextDim,
          ),
        ),
      ),
    );
  }
}