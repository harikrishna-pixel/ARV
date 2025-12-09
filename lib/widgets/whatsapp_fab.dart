import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../constants/app_theme.dart';
import '../constants/app_strings.dart';

class WhatsAppFAB extends StatefulWidget {
  const WhatsAppFAB({super.key});

  @override
  State<WhatsAppFAB> createState() => _WhatsAppFABState();
}

class _WhatsAppFABState extends State<WhatsAppFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse('https://wa.me/${AppStrings.whatsapp}');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: isMobile
              ? FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      _isPressed = true;
                    });
                    _controller.forward().then((_) {
                      _controller.reverse().then((_) {
                        setState(() {
                          _isPressed = false;
                        });
                      });
                    });
                    _openWhatsApp();
                  },
                  backgroundColor: const Color(0xFF25D366),
                  elevation: 8,
                  child: const Icon(
                    Icons.call,
                    color: AppTheme.primaryWhite,
                  ),
                )
              : FloatingActionButton.extended(
                  onPressed: () {
                    setState(() {
                      _isPressed = true;
                    });
                    _controller.forward().then((_) {
                      _controller.reverse().then((_) {
                        setState(() {
                          _isPressed = false;
                        });
                      });
                    });
                    _openWhatsApp();
                  },
                  backgroundColor: const Color(0xFF25D366),
                  elevation: 8,
                  icon: const Icon(
                    Icons.call,
                    color: AppTheme.primaryWhite,
                  ),
                  label: const Text(
                    'WhatsApp Us',
                    style: TextStyle(
                      color: AppTheme.primaryWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
        );
      },
    );
  }
}

