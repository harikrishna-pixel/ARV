import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class AnimatedSection extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Axis direction;

  const AnimatedSection({
    super.key,
    required this.child,
    this.delay = const Duration(milliseconds: 50),
    this.direction = Axis.vertical,
  });

  @override
  State<AnimatedSection> createState() => _AnimatedSectionState();
}

class _AnimatedSectionState extends State<AnimatedSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    final isVertical = widget.direction == Axis.vertical;
    _slideAnimation = Tween<Offset>(
      begin: Offset(isVertical ? 0 : 0.3, isVertical ? 0.3 : 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 1.0, curve: Curves.easeOut),
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _checkVisibility() {
    if (!_hasAnimated && mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _hasAnimated) return;
        
        final renderBox = context.findRenderObject() as RenderBox?;
        if (renderBox != null && renderBox.attached) {
          try {
            final position = renderBox.localToGlobal(Offset.zero);
            final screenHeight = MediaQuery.of(context).size.height;
            
            // Trigger animation when widget enters viewport
            if (position.dy < screenHeight * 0.9 && position.dy > -renderBox.size.height) {
              Future.delayed(widget.delay, () {
                if (mounted && !_hasAnimated) {
                  setState(() {
                    _hasAnimated = true;
                  });
                  _controller.forward();
                }
              });
            }
          } catch (e) {
            // If position calculation fails, trigger animation anyway after delay
            Future.delayed(widget.delay, () {
              if (mounted && !_hasAnimated) {
                setState(() {
                  _hasAnimated = true;
                });
                _controller.forward();
              }
            });
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    _checkVisibility();

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: widget.child,
      ),
    );
  }
}
