import 'package:flutter/widgets.dart';

/// Tracks whether this widget is inside the visible part of the page's
/// vertical scroll view and reports changes through
/// [onViewportVisibilityChanged].
///
/// Used to start entrance animations only when a section scrolls into view,
/// and to pause continuous animations while they are off screen.
mixin ViewportVisibilityMixin<T extends StatefulWidget> on State<T> {
  ScrollPosition? _scrollPosition;
  double _viewportHeight = 0;
  bool? _isVisible; // null until first measured
  bool _tracking = true;

  /// How far (logical pixels) the widget must be inside the viewport
  /// before it counts as visible.
  double get viewportInset => 0;

  /// Called whenever the widget enters or leaves the viewport.
  void onViewportVisibilityChanged(bool visible);

  /// Stops tracking, e.g. once a one-shot animation has been triggered.
  void stopViewportTracking() {
    _tracking = false;
    _scrollPosition?.removeListener(_checkVisibility);
    _scrollPosition = null;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_tracking) return;

    // Depending on the screen size re-runs this on window resize.
    _viewportHeight = MediaQuery.sizeOf(context).height;

    // Skip nested horizontal lists (e.g. the projects carousel) and listen
    // to the page's own vertical scroll position.
    final position = Scrollable.maybeOf(context, axis: Axis.vertical)?.position;
    if (!identical(position, _scrollPosition)) {
      _scrollPosition?.removeListener(_checkVisibility);
      _scrollPosition = position?..addListener(_checkVisibility);
    }

    // Measure once layout has happened.
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (!mounted || !_tracking) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;

    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    final inset = viewportInset;
    final visible = top < _viewportHeight - inset && bottom > inset;

    if (visible != _isVisible) {
      _isVisible = visible;
      onViewportVisibilityChanged(visible);
    }
  }

  @override
  void dispose() {
    _scrollPosition?.removeListener(_checkVisibility);
    super.dispose();
  }
}
