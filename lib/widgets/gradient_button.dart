import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../constants/app_fonts.dart';

class GradientButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLarge;

  const GradientButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLarge = true,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return GestureDetector(
            onTap: widget.onPressed,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: widget.isLarge ? 48 : 32,
                vertical: widget.isLarge ? 18 : 14,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryWhite,
                    AppTheme.primaryWhite.withOpacity(0.9),
                  ],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryWhite.withOpacity(
                      0.3 + (_controller.value * 0.2),
                    ),
                    blurRadius: 20 + (_controller.value * 10),
                    spreadRadius: _controller.value * 5,
                  ),
                ],
              ),
              child: Text(
                widget.text,
                style: AppFonts.buttonLarge.copyWith(
                  color: AppTheme.primaryBlack,
                  fontSize: widget.isLarge ? 18 : 16,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
