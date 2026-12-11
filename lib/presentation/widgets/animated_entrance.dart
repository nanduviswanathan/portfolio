import 'dart:async';

import 'package:flutter/material.dart';

import 'viewport_visibility.dart';

/// Fades its child in and moves it up a few pixels when it scrolls into
/// view, after an optional [delay] (used to stagger items).
///
/// Shows the child immediately when the visitor's system asks for reduced
/// motion.
class AnimatedEntrance extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const AnimatedEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  State<AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin, ViewportVisibilityMixin {
  static const double _travel = 16; // logical pixels

  late final AnimationController _controller;
  late final Animation<double> _progress;
  Timer? _delayTimer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _progress = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started && MediaQuery.disableAnimationsOf(context)) {
      stopViewportTracking();
      _started = true;
      _controller.value = 1;
    }
  }

  // Start once the element is at least 40px inside the screen.
  @override
  double get viewportInset => 40;

  @override
  void onViewportVisibilityChanged(bool visible) {
    if (!visible || _started) return;
    stopViewportTracking();
    _delayTimer = Timer(widget.delay, () {
      if (!mounted) return;
      setState(() => _started = true);
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _progress,
      child: AnimatedBuilder(
        animation: _progress,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, _travel * (1 - _progress.value)),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}
