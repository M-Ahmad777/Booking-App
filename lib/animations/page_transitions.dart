import 'package:pixel_snap/cupertino.dart';

// =============================================================================
// VOYAGER — page_transitions.dart
// Custom page routes for that premium "shoe website" feel.
//
//   VoyagerRoute        — default: iOS-style slide with custom curve & timing
//   BloomRoute          — card expands and blooms into the next screen
//   FadeUpRoute         — fade + slide up (used for modals: booking, payment)
//   SlideUpRoute        — slides up from bottom (confirmation sheet)
//
// Usage:
//   Navigator.of(context).push(VoyagerRoute(HotelDetailScreen(hotel: h)));
//   Navigator.of(context).push(FadeUpRoute(BookingFormScreen(hotel: h)));
// =============================================================================

// ─── VOYAGER ROUTE ────────────────────────────────────────────────────────────
// Polished iOS-style horizontal slide with a longer, smoother curve.

class VoyagerRoute<T> extends PageRoute<T> {
  final Widget page;

  VoyagerRoute(this.page) : super(fullscreenDialog: false);

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 420);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 340);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) {
    return page;
  }

  @override
  Widget buildTransitions(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
      ) {
    // Incoming page slides in from the right
    final slide = Tween(
      begin: const Offset(1.0, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeInOutCubic,
      reverseCurve: Curves.easeInCubic,
    ));

    // Previous page slides slightly left (iOS depth cue)
    final prevSlide = Tween(
      begin: Offset.zero,
      end: const Offset(-0.22, 0),
    ).animate(CurvedAnimation(
      parent: secondaryAnimation,
      curve: Curves.easeInOutCubic,
    ));

    // Slight fade on incoming screen
    final fade = Tween(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: animation, curve: const Interval(0, 0.5)),
    );

    return SlideTransition(
      position: prevSlide,
      child: SlideTransition(
        position: slide,
        child: FadeTransition(opacity: fade, child: child),
      ),
    );
  }
}

// ─── BLOOM ROUTE ──────────────────────────────────────────────────────────────
// The card "blooms" open — scales from slightly smaller + fades in.
// The effect makes it feel like the card expanded into the screen.

class BloomRoute<T> extends PageRoute<T> {
  final Widget page;

  BloomRoute(this.page) : super(fullscreenDialog: false);

  @override
  Color? get barrierColor => null;
  @override
  String? get barrierLabel => null;
  @override
  bool get maintainState => true;
  @override
  Duration get transitionDuration => const Duration(milliseconds: 480);
  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 360);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) =>
      page;

  @override
  Widget buildTransitions(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
      ) {
    final scale = Tween(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
    );

    final fade = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: animation, curve: const Interval(0, 0.55, curve: Curves.easeOut)),
    );

    // Previous screen dims and scales down slightly
    final prevScale = Tween(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeInOut),
    );
    final prevFade = Tween(begin: 1.0, end: 0.7).animate(
      CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeIn),
    );

    return ScaleTransition(
      scale: prevScale,
      child: FadeTransition(
        opacity: prevFade,
        child: ScaleTransition(
          scale: scale,
          child: FadeTransition(opacity: fade, child: child),
        ),
      ),
    );
  }
}

// ─── FADE UP ROUTE ────────────────────────────────────────────────────────────
// Slides up from below + fades in. Used for booking form and payment sheets.

class FadeUpRoute<T> extends PageRoute<T> {
  final Widget page;

  FadeUpRoute(this.page) : super(fullscreenDialog: true);

  @override
  Color? get barrierColor => const Color(0x88000000);
  @override
  String? get barrierLabel => null;
  @override
  bool get maintainState => true;
  @override
  Duration get transitionDuration => const Duration(milliseconds: 440);
  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 320);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) =>
      page;

  @override
  Widget buildTransitions(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
      ) {
    final slide = Tween(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    ));

    final fade = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: animation, curve: const Interval(0, 0.5, curve: Curves.easeOut)),
    );

    return SlideTransition(
      position: slide,
      child: FadeTransition(opacity: fade, child: child),
    );
  }
}

// ─── SLIDE UP ROUTE ───────────────────────────────────────────────────────────
// Full slide-up from bottom. Used for confirmation screen.

class SlideUpRoute<T> extends PageRoute<T> {
  final Widget page;

  SlideUpRoute(this.page) : super(fullscreenDialog: true);

  @override
  Color? get barrierColor => const Color(0xAA000000);
  @override
  String? get barrierLabel => null;
  @override
  bool get maintainState => true;
  @override
  Duration get transitionDuration => const Duration(milliseconds: 500);
  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 360);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) =>
      page;

  @override
  Widget buildTransitions(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
      ) {
    final slide = Tween(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInCubic,
    ));

    return SlideTransition(position: slide, child: child);
  }
}

// ─── MODAL SHEET ROUTE ────────────────────────────────────────────────────────
// Thin wrapper to show a bottom sheet as a full route with backdrop.
// Used for date picker and guest picker modals.

Future<T?> showVoyagerModal<T>({
  required BuildContext context,
  required Widget child,
}) {
  return showCupertinoModalPopup<T>(
    context: context,
    barrierColor: const Color(0x88000000),
    builder: (_) => child,
  );
}