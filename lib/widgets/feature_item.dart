import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../constants/app_theme.dart';
import '../constants/app_fonts.dart';
import 'animated_section.dart';

class FeatureItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final int index;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.index,
  });

  @override
  State<FeatureItem> createState() => _FeatureItemState();
}

class _FeatureItemState extends State<FeatureItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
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
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    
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
          return Transform.translate(
            offset: Offset(0, -5 * _controller.value),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(isMobile ? 20 : 32),
              decoration: BoxDecoration(
                color: AppTheme.blackishGrey,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.primaryWhite.withOpacity(
                    0.1 + (_controller.value * 0.2),
                  ),
                  width: 1 + (_controller.value * 1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryWhite.withOpacity(
                      0.05 + (_controller.value * 0.1),
                    ),
                    blurRadius: 15 + (_controller.value * 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: isMobile ? 60 : 80,
                    height: isMobile ? 60 : 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryWhite.withOpacity(0.1),
                          AppTheme.primaryWhite.withOpacity(0.05),
                        ],
                      ),
                    ),
                    child: Icon(
                      widget.icon,
                      size: isMobile ? 30 : 40,
                      color: AppTheme.primaryWhite,
                    ),
                  ),
                  SizedBox(height: isMobile ? 16 : 24),
                  Text(
                    widget.title,
                    style: AppFonts.heading5.copyWith(
                      fontSize: isMobile ? 18 : 24,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.visible,
                  ),
                  SizedBox(height: isMobile ? 8 : 12),
                  Text(
                    widget.description,
                    style: (isMobile ? AppFonts.bodySmall : AppFonts.bodyMedium).copyWith(
                      color: Colors.grey[400],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 4,
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
