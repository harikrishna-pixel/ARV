import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../constants/app_theme.dart';
import '../constants/app_fonts.dart';
import '../constants/app_strings.dart';
import '../widgets/hero_section.dart';
import '../widgets/product_card.dart';
import '../widgets/feature_item.dart';
import '../widgets/contact_section.dart';
import '../widgets/animated_section.dart';
import '../widgets/whatsapp_fab.dart';
import '../widgets/app_bar_widget.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _productsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBlack,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                // Hero Section
                HeroSection(
                  scrollController: _scrollController,
                  productsKey: _productsKey,
                  contactKey: _contactKey,
                ),
            
            // Products Section
            Container(
              key: _productsKey,
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveBreakpoints.of(context).isMobile ? 24 : 96,
                vertical: 80,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.primaryBlack,
                    AppTheme.blackishGrey,
                  ],
                ),
              ),
              child: Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.scale(
                          scale: 0.8 + (0.2 * value),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Text(
                          'Our Products',
                          style: ResponsiveBreakpoints.of(context).isMobile
                              ? AppFonts.heading3
                              : AppFonts.heading2,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 80,
                          height: 4,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryWhite,
                                AppTheme.primaryWhite.withOpacity(0.3),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Premium Quality Eco-Friendly Bags & Apparels',
                    style: AppFonts.bodyLarge.copyWith(
                      color: Colors.grey[400],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  
                  // Jute Bags Section
                  _buildProductCategory(
                    context,
                    categoryName: AppStrings.juteBag,
                    products: [
                      'assets/jute_bag1.jpg',
                      'assets/jute_bag2.jpg',
                      'assets/jute_bag3.jpg',
                      'assets/jute_bag4.jpg',
                      'assets/jute_bag5.jpg',
                      'assets/jute_bag6.png',
                      'assets/jute_bag7.png',
                      'assets/jute_bag8.png',
                      'assets/jute9.png',
                      'assets/jute_bag10.png',
                    ],
                    startIndex: 0,
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Canvas Bags Section
                  _buildProductCategory(
                    context,
                    categoryName: AppStrings.canvasBag,
                    products: [
                      'assets/canvas_bag.png',
                      'assets/canvas_bag1.png',
                      'assets/canvas_img2.png',
                      'assets/canvas_img3.png',
                      'assets/canvas5.png',
                    ],
                    startIndex: 10,
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Cotton Bags Section
                  _buildProductCategory(
                    context,
                    categoryName: AppStrings.cottonBag,
                    products: [
                      'assets/cotton_bag.jpg',
                      'assets/cotton_bag2.png',
                      'assets/cotton_bag3.png',
                      'assets/cotton_bag4.png',
                      'assets/cotton_bag5.png',
                      'assets/cotton_bag6.png',
                      'assets/cotton_bag7.png',
                      'assets/cotton_bag8.png',
                      'assets/cotton_bag9.png',
                      'assets/cotton_bag10.png',
                    ],
                    startIndex: 12,
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Apparels Section
                  _buildProductCategory(
                    context,
                    categoryName: AppStrings.apparels,
                    products: [
                      'assets/apperales1.png',
                      'assets/apperals2.png',
                      'assets/apparles3.png',
                      'assets/appareles4.png',
                      'assets/appareles5.png',
                      'assets/apparles6.png',
                      'assets/apparles7.png',
                      'assets/apparales8.png',
                      'assets/apparles9.png',
                      'assets/apparales10.png'
                    ],
                    startIndex: 21,
                  ),
                ],
              ),
            ),

            // Features Section
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveBreakpoints.of(context).isMobile ? 24 : 96,
                vertical: 80,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.blackishGrey,
                    AppTheme.primaryBlack,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Our Features',
                    style: ResponsiveBreakpoints.of(context).isMobile
                        ? AppFonts.heading3.copyWith(fontSize: 28)
                        : AppFonts.heading2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'What Makes Us Different',
                    style: ResponsiveBreakpoints.of(context).isMobile
                        ? AppFonts.bodyMedium.copyWith(color: Colors.grey[400])
                        : AppFonts.bodyLarge.copyWith(color: Colors.grey[400]),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: ResponsiveBreakpoints.of(context).isMobile ? 40 : 64),
                  LayoutBuilder(
                      builder: (context, constraints) {
                        final screenWidth = MediaQuery.of(context).size.width;
                        final isMobile = screenWidth <= 600;
                        final isTablet = screenWidth > 600 && screenWidth <= 900;
                        
                        int crossAxisCount;
                        double childAspectRatio;
                        
                        if (isMobile) {
                          crossAxisCount = 2;
                          childAspectRatio = 1.1;
                        } else if (isTablet) {
                          crossAxisCount = 2;
                          childAspectRatio = 1.0;
                        } else {
                          crossAxisCount = 3;
                          childAspectRatio = 0.9;
                        }
                        
                        return GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: crossAxisCount,
                          childAspectRatio: childAspectRatio,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          children: [
                            FeatureItem(
                              icon: Icons.local_shipping,
                              title: AppStrings.panIndiaDelivery,
                              description: AppStrings.panIndiaDescription,
                              index: 0,
                            ),
                            FeatureItem(
                              icon: Icons.brush,
                              title: AppStrings.customDesign,
                              description: AppStrings.customDesignDescription,
                              index: 1,
                            ),
                            FeatureItem(
                              icon: Icons.verified,
                              title: AppStrings.highQuality,
                              description: AppStrings.highQualityDescription,
                              index: 2,
                            ),
                            FeatureItem(
                              icon: Icons.speed,
                              title: AppStrings.fastDelivery,
                              description: AppStrings.fastDeliveryDescription,
                              index: 3,
                            ),
                            FeatureItem(
                              icon: Icons.eco,
                              title: AppStrings.ecoFriendly,
                              description: AppStrings.ecoFriendlyDescription,
                              index: 4,
                            ),
                            FeatureItem(
                              icon: Icons.attach_money,
                              title: AppStrings.competitivePricing,
                              description: AppStrings.competitivePricingDescription,
                              index: 5,
                            ),
                          ],
                        );
                      },
                    ),
                  GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 0.9,
                            crossAxisSpacing: 24,
                            mainAxisSpacing: 24,
                          ),
                          itemCount: 6,
                          itemBuilder: (context, index) {
                            final features = [
                              {
                                'icon': Icons.local_shipping,
                                'title': AppStrings.panIndiaDelivery,
                                'description': AppStrings.panIndiaDescription,
                              },
                              {
                                'icon': Icons.brush,
                                'title': AppStrings.customDesign,
                                'description': AppStrings.customDesignDescription,
                              },
                              {
                                'icon': Icons.verified,
                                'title': AppStrings.highQuality,
                                'description': AppStrings.highQualityDescription,
                              },
                              {
                                'icon': Icons.speed,
                                'title': AppStrings.fastDelivery,
                                'description': AppStrings.fastDeliveryDescription,
                              },
                              {
                                'icon': Icons.eco,
                                'title': AppStrings.ecoFriendly,
                                'description': AppStrings.ecoFriendlyDescription,
                              },
                              {
                                'icon': Icons.attach_money,
                                'title': AppStrings.competitivePricing,
                                'description':
                                    AppStrings.competitivePricingDescription,
                              },
                            ];
                            return FeatureItem(
                              icon: features[index]['icon'] as IconData,
                              title: features[index]['title'] as String,
                              description:
                                  features[index]['description'] as String,
                              index: index,
                            );
                          },
                        ),
                ],
              ),
            ),

            // About Section
            Container(
              key: _aboutKey,
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveBreakpoints.of(context).isMobile ? 24 : 96,
                vertical: 80,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.primaryBlack,
                    AppTheme.blackishGrey,
                  ],
                ),
              ),
              child: Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 30 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      'About Us',
                      style: ResponsiveBreakpoints.of(context).isMobile
                          ? AppFonts.heading3
                          : AppFonts.heading2,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 32),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 30 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 800),
                      padding: EdgeInsets.all(ResponsiveBreakpoints.of(context).isMobile ? 20 : 32),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.blackishGrey.withOpacity(0.5),
                            AppTheme.darkGrey.withOpacity(0.3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppTheme.primaryWhite.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              AppStrings.companyName,
                              style: AppFonts.heading4,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 12),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              AppStrings.companySubtitle,
                              style: AppFonts.bodyLarge.copyWith(
                                color: Colors.grey[400],
                                letterSpacing: 2,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'We are a leading manufacturer and supplier of premium eco-friendly bags and apparels across India. Specializing in jute, canvas, cotton bags, and custom-designed apparels, we offer tailored solutions with unmatched quality and fast delivery within 3-4 days.',
                            style: AppFonts.bodyMedium.copyWith(
                              color: Colors.grey[400],
                              height: 1.8,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 24,
                            runSpacing: 16,
                            children: [
                              _buildAboutPoint(
                                context,
                                icon: Icons.verified_user,
                                title: 'Trusted Quality',
                                description: 'ISO certified manufacturing with strict quality control',
                              ),
                              _buildAboutPoint(
                                context,
                                icon: Icons.groups,
                                title: 'Pan India Clients',
                                description: 'Serving businesses across all Indian states',
                              ),
                              _buildAboutPoint(
                                context,
                                icon: Icons.eco,
                                title: '100% Eco-Friendly',
                                description: 'Sustainable materials for a greener tomorrow',
                              ),
                              _buildAboutPoint(
                                context,
                                icon: Icons.design_services,
                                title: 'Custom Solutions',
                                description: 'Tailored designs to match your brand identity',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Services Section
            Container(
              key: _servicesKey,
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveBreakpoints.of(context).isMobile ? 24 : 96,
                vertical: 80,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.blackishGrey,
                    AppTheme.primaryBlack,
                  ],
                ),
              ),
              child: Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 30 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      'Our Services',
                      style: ResponsiveBreakpoints.of(context).isMobile
                          ? AppFonts.heading3
                          : AppFonts.heading2,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 48),
                  ResponsiveBreakpoints.of(context).isMobile
                      ? LayoutBuilder(
                          builder: (context, constraints) {
                            // Use 1 column for very small screens, 2 columns for normal mobile
                            final crossAxisCount = constraints.maxWidth < 360 ? 1 : 2;
                            final childAspectRatio = constraints.maxWidth < 360 ? 1.0 : 0.85;
                            
                            return GridView.count(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisCount: crossAxisCount,
                              childAspectRatio: childAspectRatio,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              children: [
                                _buildServiceItem(
                                  context,
                                  icon: Icons.brush,
                                  title: 'Custom Design',
                                  description:
                                      'Get bags tailored to your unique requirements and branding needs',
                                  index: 0,
                                ),
                                _buildServiceItem(
                                  context,
                                  icon: Icons.local_shipping,
                                  title: 'Pan India Delivery',
                                  description:
                                      'We deliver our premium bags across all states in India',
                                  index: 1,
                                ),
                                _buildServiceItem(
                                  context,
                                  icon: Icons.speed,
                                  title: 'Fast Delivery',
                                  description:
                                      'Receive your order within 3-4 days maximum with Quality',
                                  index: 2,
                                ),
                                _buildServiceItem(
                                  context,
                                  icon: Icons.support_agent,
                                  title: 'Customer Support',
                                  description:
                                      '24/7 customer support for all your queries and concerns',
                                  index: 3,
                                ),
                              ],
                            );
                          },
                        )
                      : ResponsiveBreakpoints.of(context).isTablet
                          ? GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.2,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                              ),
                              itemCount: 4,
                              itemBuilder: (context, index) {
                                final services = [
                                  {
                                    'icon': Icons.brush,
                                    'title': 'Custom Design',
                                    'description':
                                        'Get bags tailored to your unique requirements and branding needs',
                                  },
                                  {
                                    'icon': Icons.local_shipping,
                                    'title': 'Pan India Delivery',
                                    'description':
                                        'We deliver our premium bags across all states in India',
                                  },
                                  {
                                    'icon': Icons.speed,
                                    'title': 'Fast Delivery',
                                    'description':
                                        'Receive your order within 3-4 days maximum',
                                  },
                                  {
                                    'icon': Icons.support_agent,
                                    'title': 'Customer Support',
                                    'description':
                                        '24/7 customer support for all your queries and concerns',
                                  },
                                ];
                                return _buildServiceItem(
                                  context,
                                  icon: services[index]['icon'] as IconData,
                                  title: services[index]['title'] as String,
                                  description:
                                      services[index]['description'] as String,
                                  index: index,
                                );
                              },
                            )
                          : GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                childAspectRatio: 0.95,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                              ),
                              itemCount: 4,
                              itemBuilder: (context, index) {
                                final services = [
                                  {
                                    'icon': Icons.brush,
                                    'title': 'Custom Design',
                                    'description':
                                        'Get bags tailored to your unique requirements and branding needs',
                                  },
                                  {
                                    'icon': Icons.local_shipping,
                                    'title': 'Pan India Delivery',
                                    'description':
                                        'We deliver our premium bags across all states in India',
                                  },
                                  {
                                    'icon': Icons.speed,
                                    'title': 'Fast Delivery',
                                    'description':
                                        'Receive your order within 3-4 days maximum',
                                  },
                                  {
                                    'icon': Icons.support_agent,
                                    'title': 'Customer Support',
                                    'description':
                                        '24/7 customer support for all your queries and concerns',
                                  },
                                ];
                                return _buildServiceItem(
                                  context,
                                  icon: services[index]['icon'] as IconData,
                                  title: services[index]['title'] as String,
                                  description:
                                      services[index]['description'] as String,
                                  index: index,
                                );
                              },
                            ),
                ],
              ),
            ),

            // Contact Section / Footer
            Container(
              key: _contactKey,
              child: const ContactSection(),
            ),
            const SizedBox(height: 32),
              ],
            ),
          ),
          
          // Fixed Navigation Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppBarWidget(
              productsKey: _productsKey,
              aboutKey: _aboutKey,
              servicesKey: _servicesKey,
              contactKey: _contactKey,
            ),
          ),
        ],
      ),
      floatingActionButton: const WhatsAppFAB(),
    );
  }

  Widget _buildProductCategory(
    BuildContext context, {
    required String categoryName,
    required List<String> products,
    required int startIndex,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth <= 600;
        final isTablet = screenWidth > 600 && screenWidth <= 900;
        
        // Determine grid columns based on screen width
        int crossAxisCount;
        double childAspectRatio;
        
        if (isMobile) {
          crossAxisCount = 2; // 2 columns for mobile
          childAspectRatio = 0.75;
        } else if (isTablet) {
          crossAxisCount = 3; // 3 columns for tablet
          childAspectRatio = 0.80;
        } else {
          crossAxisCount = 5; // 5 columns for desktop
          childAspectRatio = 0.88;
        }
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 24,
                vertical: 12,
              ),
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.primaryWhite.withOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border(
                  left: BorderSide(
                    color: AppTheme.primaryWhite,
                    width: 4,
                  ),
                ),
              ),
              child: Text(
                categoryName,
                style: (isMobile ? AppFonts.heading4 : AppFonts.heading3).copyWith(
                  letterSpacing: 1,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 8 : 0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: childAspectRatio,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ProductCard(
                    title: categoryName,
                    imagePath: products[index],
                    description: '',
                    index: startIndex + index,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAboutPoint(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    
    return Container(
      width: isMobile ? MediaQuery.of(context).size.width * 0.42 : 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryWhite.withOpacity(0.05),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primaryWhite.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 32,
            color: AppTheme.primaryWhite,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppFonts.heading5.copyWith(fontSize: 14),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: AppFonts.bodySmall.copyWith(
              color: Colors.grey[500],
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required int index,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index * 100)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: _ServiceCard(
              icon: icon,
              title: title,
              description: description,
            ),
          ),
        );
      },
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.blackishGrey,
              AppTheme.darkGrey,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.primaryWhite.withOpacity(_isHovered ? 0.3 : 0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: _isHovered ? 20 : 10,
              offset: Offset(0, _isHovered ? 8 : 4),
            ),
            if (_isHovered)
              BoxShadow(
                color: AppTheme.primaryWhite.withOpacity(0.1),
                blurRadius: 30,
                spreadRadius: 5,
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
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
                size: 32,
                color: AppTheme.primaryWhite,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.title,
              style: AppFonts.heading5.copyWith(fontSize: 16),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
                widget.description,
                style: AppFonts.bodySmall.copyWith(
                  color: Colors.grey[400],
                  fontSize: 12,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
