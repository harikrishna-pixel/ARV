import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../constants/app_theme.dart';
import '../constants/app_fonts.dart';
import '../constants/app_strings.dart';

class AppBarWidget extends StatelessWidget {
  final GlobalKey productsKey;
  final GlobalKey aboutKey;
  final GlobalKey servicesKey;
  final GlobalKey contactKey;

  const AppBarWidget({
    super.key,
    required this.productsKey,
    required this.aboutKey,
    required this.servicesKey,
    required this.contactKey,
  });

  void _scrollToSection(BuildContext context, GlobalKey key) {
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.1,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 48,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlack.withOpacity(0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo/Brand
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.primaryWhite,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/logo.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.shopping_bag,
                        color: AppTheme.primaryWhite,
                        size: 20,
                      );
                    },
                  ),
                ),
              ),
              if (!isMobile) ...[
                const SizedBox(width: 12),
                Text(
                  AppStrings.companyName,
                  style: AppFonts.heading5.copyWith(
                    fontSize: 18,
                  ),
                ),
              ],
            ],
          ),

          // Navigation Menu
          if (isMobile)
            PopupMenuButton<String>(
              icon: const Icon(
                Icons.menu,
                color: AppTheme.primaryWhite,
              ),
              color: AppTheme.blackishGrey,
              onSelected: (value) {
                switch (value) {
                  case 'home':
                    Scrollable.ensureVisible(
                      context,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOut,
                    );
                    break;
                  case 'products':
                    _scrollToSection(context, productsKey);
                    break;
                  case 'about':
                    _scrollToSection(context, aboutKey);
                    break;
                  case 'services':
                    _scrollToSection(context, servicesKey);
                    break;
                  case 'contact':
                    _scrollToSection(context, contactKey);
                    break;
                }
              },
              itemBuilder: (context) => [
                _buildMenuItem('Home', 'home'),
                _buildMenuItem('Products', 'products'),
                _buildMenuItem('About Us', 'about'),
                _buildMenuItem('Services', 'services'),
                _buildMenuItem('Contact Us', 'contact'),
              ],
            )
          else
            Row(
              children: [
                _buildNavButton(context, 'Home', () {
                  Scrollable.ensureVisible(
                    context,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                  );
                }),
                const SizedBox(width: 24),
                _buildNavButton(
                    context, 'Products', () => _scrollToSection(context, productsKey)),
                const SizedBox(width: 24),
                _buildNavButton(
                    context, 'About Us', () => _scrollToSection(context, aboutKey)),
                const SizedBox(width: 24),
                _buildNavButton(
                    context, 'Services', () => _scrollToSection(context, servicesKey)),
                const SizedBox(width: 24),
                _buildNavButton(
                    context, 'Contact Us', () => _scrollToSection(context, contactKey)),
              ],
            ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _buildMenuItem(String title, String value) {
    return PopupMenuItem<String>(
      value: value,
      child: Text(
        title,
        style: AppFonts.bodyMedium,
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          title,
          style: AppFonts.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

