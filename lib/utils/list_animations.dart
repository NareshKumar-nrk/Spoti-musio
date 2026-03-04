import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Staggered animation for list items with fade-in and slide-up effect
class StaggeredListItem extends StatelessWidget {
  final int index;
  final Widget child;
  final Duration baseDuration;
  final Duration staggerDuration;
  final double slideDistance;

  const StaggeredListItem({
    super.key,
    required this.index,
    required this.child,
    this.baseDuration = const Duration(milliseconds: 200),
    this.staggerDuration = const Duration(milliseconds: 30),
    this.slideDistance = 20.0,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: baseDuration + staggerDuration * index.clamp(0, 20),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, slideDistance * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

/// Fade-in animation for cards with scale effect
class FadeInCard extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;
  final double scaleStart;
  final double scaleEnd;

  const FadeInCard({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.scaleStart = 0.95,
    this.scaleEnd = 1.0,
  });

  @override
  State<FadeInCard> createState() => _FadeInCardState();
}

class _FadeInCardState extends State<FadeInCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _scaleAnimation = Tween<double>(
      begin: widget.scaleStart,
      end: widget.scaleEnd,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    Future.delayed(widget.delay + Duration(milliseconds: widget.index * 50), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}

/// Slide transition for page navigation
class SlidePageTransition extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;
  final Axis axis;
  final double distance;

  const SlidePageTransition({
    super.key,
    required this.child,
    required this.animation,
    this.axis = Axis.horizontal,
    this.distance = 30.0,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: axis == Axis.horizontal
            ? const Offset(0.1, 0)
            : const Offset(0, 0.1),
        end: Offset.zero,
      ).animate(animation),
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }
}

/// Shared axis transition for tab switching
class SharedAxisTransition extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;
  final Axis axis;

  const SharedAxisTransition({
    super.key,
    required this.child,
    required this.animation,
    this.axis = Axis.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: axis == Axis.horizontal ? const Offset(0.3, 0) : const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOutCubic,
      )),
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }
}

/// Scale and fade transition for dialogs and bottom sheets
class ScaleFadeTransition extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;

  const ScaleFadeTransition({
    super.key,
    required this.child,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
      ),
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }
}

/// Custom scroll behavior with smooth dragging
class SmoothScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
        PointerDeviceKind.invertedStylus,
      };
}

/// Animated list with automatic staggered animations
class AnimatedStaggeredList extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Axis scrollDirection;
  final EdgeInsetsGeometry? padding;

  const AnimatedStaggeredList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.scrollDirection = Axis.vertical,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      scrollDirection: scrollDirection,
      padding: padding,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return StaggeredListItem(
          index: index,
          child: itemBuilder(context, index),
        );
      },
    );
  }
}

/// Grid with fade-in animations
class AnimatedGrid extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final int crossAxisCount;
  final double childAspectRatio;
  final EdgeInsetsGeometry? padding;

  const AnimatedGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.crossAxisCount = 2,
    this.childAspectRatio = 1,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemCount,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      padding: padding,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return FadeInCard(
          index: index,
          child: itemBuilder(context, index),
        );
      },
    );
  }
}
