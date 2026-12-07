import 'package:flutter/material.dart';

/// Animates its [child] into view with a smooth fade and upward slide
/// once the widget enters the viewport of [scrollController].
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final ScrollController scrollController;
  final Duration duration;
  final Duration delay;
  final double offsetY;
  final VoidCallback? onReveal;

  const ScrollReveal({
    super.key,
    required this.child,
    required this.scrollController,
    this.duration = const Duration(milliseconds: 650),
    this.delay = Duration.zero,
    this.offsetY = 24,
    this.onReveal,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _opacity = curved;
    _slide = Tween<Offset>(
      begin: Offset(0, widget.offsetY),
      end: Offset.zero,
    ).animate(curved);

    widget.scrollController.addListener(_checkVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (_revealed || !mounted) return;
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final position = renderObject.localToGlobal(Offset.zero);
    final viewportHeight = MediaQuery.of(context).size.height;

    if (position.dy < viewportHeight * 0.92) {
      _revealed = true;
      widget.onReveal?.call();
      widget.scrollController.removeListener(_checkVisibility);
      if (widget.delay == Duration.zero) {
        _controller.forward();
      } else {
        Future.delayed(widget.delay, () {
          if (mounted) _controller.forward();
        });
      }
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => Opacity(
        opacity: _opacity.value,
        child: Transform.translate(
          offset: _slide.value,
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}
