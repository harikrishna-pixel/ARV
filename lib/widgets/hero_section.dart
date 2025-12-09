import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../constants/app_theme.dart';
import '../constants/app_fonts.dart';
import '../constants/app_strings.dart';
import 'animated_section.dart';
import 'gradient_button.dart';

class HeroSection extends StatelessWidget {
  final ScrollController scrollController;
  final GlobalKey productsKey;
  final GlobalKey contactKey;

  const HeroSection({
    super.key,
    required this.scrollController,
    required this.productsKey,
    required this.contactKey,
  });

  void _scrollToProducts() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (productsKey.currentContext != null) {
        Scrollable.ensureVisible(
          productsKey.currentContext!,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
          alignment: 0.1,
        );
      } else {
        scrollController.animateTo(
          600,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    final isTablet = ResponsiveBreakpoints.of(context).isTablet;

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryBlack,
            AppTheme.blackishGrey,
            AppTheme.primaryBlack,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Animated background elements
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.primaryWhite.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            left: -150,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.blackishGrey.withOpacity(0.3),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : isTablet ? 48 : 96,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AnimatedSection(
                      delay: const Duration(milliseconds: 50),
                      child: Column(
                        children: [
                          Text(
                            AppStrings.companyName,
                            style: isMobile
                                ? AppFonts.heading3
                                : AppFonts.heading1,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            AppStrings.companySubtitle,
                            style: AppFonts.bodyLarge.copyWith(
                              color: Colors.grey[400],
                              letterSpacing: 3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                    AnimatedSection(
                      delay: const Duration(milliseconds: 100),
                      child: Text(
                        AppStrings.heroTitle,
                        style: isMobile
                            ? AppFonts.heading4
                            : AppFonts.heading2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 24),
                    AnimatedSection(
                      delay: const Duration(milliseconds: 150),
                      child: Text(
                        AppStrings.heroSubtitle,
                        style: AppFonts.heading5.copyWith(
                          color: Colors.grey[300],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 32),
                    AnimatedSection(
                      delay: const Duration(milliseconds: 200),
                      child: SizedBox(
                        width: isMobile ? double.infinity : 600,
                        child: Text(
                          AppStrings.heroDescription,
                          style: AppFonts.bodyLarge.copyWith(
                            color: Colors.grey[400],
                            height: 1.8,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    AnimatedSection(
                      delay: const Duration(milliseconds: 250),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GradientButton(
                            text: AppStrings.getStarted,
                            onPressed: _scrollToProducts,
                            isLarge: !isMobile,
                          ),
                          if (!isMobile) const SizedBox(width: 24),
                          if (!isMobile)
                            GradientButton(
                              text: AppStrings.contactUs,
                              onPressed: () {
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  if (contactKey.currentContext != null) {
                                    Scrollable.ensureVisible(
                                      contactKey.currentContext!,
                                      duration: const Duration(milliseconds: 800),
                                      curve: Curves.easeInOut,
                                      alignment: 0.1,
                                    );
                                  }
                                });
                              },
                              isLarge: !isMobile,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
