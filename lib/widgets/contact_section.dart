import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../constants/app_theme.dart';
import '../constants/app_fonts.dart';
import '../constants/app_strings.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html show window;
import 'package:flutter/foundation.dart' show kIsWeb;

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String url) async {
    if (kIsWeb) {
      html.window.open(url, '_blank');
    } else {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  Future<void> _callPhone(String phone) async {
    if (kIsWeb) {
      html.window.open('tel:$phone', '_self');
    } else {
      final uri = Uri.parse('tel:$phone');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  Future<void> _openWhatsApp(String phone) async {
    final url = 'https://wa.me/$phone';
    if (kIsWeb) {
      html.window.open(url, '_blank');
    } else {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  Future<void> _sendEmail(String email) async {
    // Try to open Gmail web first
    final gmailUri = Uri.parse('https://mail.google.com/mail/?view=cm&fs=1&to=$email&su=Inquiry from ARV VENTURES Website');
    
    try {
      if (await canLaunchUrl(gmailUri)) {
        await launchUrl(gmailUri, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (e) {
      print('Gmail web failed: $e');
    }
    
    // Fallback to mailto
    try {
      final mailtoUri = Uri.parse('mailto:$email?subject=Inquiry from ARV VENTURES Website');
      if (await canLaunchUrl(mailtoUri)) {
        await launchUrl(mailtoUri, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (e) {
      print('Mailto with subject failed: $e');
    }
    
    // Final fallback to simple mailto
    try {
      final mailtoUri = Uri.parse('mailto:$email');
      if (await canLaunchUrl(mailtoUri)) {
        await launchUrl(mailtoUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      print('Simple mailto failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 96,
        vertical: isMobile ? 60 : 80,
      ),
      decoration: BoxDecoration(
        color: AppTheme.blackishGrey,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.blackishGrey,
            AppTheme.darkGrey,
          ],
        ),
      ),
      child: Column(
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isMobile ? MediaQuery.of(context).size.width - 40 : double.infinity,
            ),
            child: Text(
              'Get In Touch',
              style: isMobile 
                  ? AppFonts.heading3.copyWith(fontSize: 24) 
                  : AppFonts.heading2,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isMobile ? MediaQuery.of(context).size.width - 40 : 800,
            ),
            child: Text(
              AppStrings.footerDescription,
              style: (isMobile ? AppFonts.bodySmall : AppFonts.bodyLarge).copyWith(
                color: Colors.grey[400],
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: isMobile ? 40 : 64),
          // Contact Cards
          LayoutBuilder(
              builder: (context, constraints) {
                final screenWidth = MediaQuery.of(context).size.width;
                final isMobile = screenWidth <= 600;
                final isTablet = screenWidth > 600 && screenWidth <= 900;
                
                int crossAxisCount;
                double childAspectRatio;
                
                if (isMobile) {
                  crossAxisCount = 2;
                  childAspectRatio = 0.95;
                } else if (isTablet) {
                  crossAxisCount = 2;
                  childAspectRatio = 1.8;
                } else {
                  crossAxisCount = 4;
                  childAspectRatio = 1.0;
                }
                
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: childAspectRatio,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildContactCard(
                      context,
                      icon: Icons.phone,
                      title: 'Phone',
                      subtitle: AppStrings.phone1,
                      subtitle2: AppStrings.phone2,
                      onTap: () => _callPhone(AppStrings.phone1),
                      index: 0,
                    ),
                    _buildContactCard(
                      context,
                      icon: Icons.email,
                      title: 'Email',
                      subtitle: AppStrings.email,
                      onTap: () => _sendEmail(AppStrings.email),
                      index: 1,
                    ),
                    _buildContactCard(
                      context,
                      icon: Icons.call,
                      title: 'WhatsApp',
                      subtitle: AppStrings.whatsapp,
                      onTap: () => _openWhatsApp(AppStrings.whatsapp),
                      index: 2,
                    ),
                    _buildContactCard(
                      context,
                      icon: Icons.location_on,
                      title: 'Location',
                      subtitle: 'View on Google Maps',
                      onTap: () => _launchUrl(AppStrings.locationUrl),
                      index: 3,
                    ),
                  ],
                );
              },
            ),
          ResponsiveBreakpoints.of(context).isTablet
                  ? GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 1.8,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: [
                        _buildContactCard(
                          context,
                          icon: Icons.phone,
                          title: 'Phone',
                          subtitle: AppStrings.phone1,
                          subtitle2: AppStrings.phone2,
                          onTap: () => _callPhone(AppStrings.phone1),
                          index: 0,
                        ),
                        _buildContactCard(
                          context,
                          icon: Icons.email,
                          title: 'Email',
                          subtitle: AppStrings.email,
                          onTap: () => _sendEmail(AppStrings.email),
                          index: 1,
                        ),
                        _buildContactCard(
                          context,
                          icon: Icons.call,
                          title: 'WhatsApp',
                          subtitle: AppStrings.whatsapp,
                          onTap: () => _openWhatsApp(AppStrings.whatsapp),
                          index: 2,
                        ),
                        _buildContactCard(
                          context,
                          icon: Icons.location_on,
                          title: 'Location',
                          subtitle: 'View on Google Maps',
                          onTap: () => _launchUrl(AppStrings.locationUrl),
                          index: 3,
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: _buildContactCard(
                            context,
                            icon: Icons.phone,
                            title: 'Phone',
                            subtitle: AppStrings.phone1,
                            subtitle2: AppStrings.phone2,
                            onTap: () => _callPhone(AppStrings.phone1),
                            index: 0,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _buildContactCard(
                            context,
                            icon: Icons.email,
                            title: 'Email',
                            subtitle: AppStrings.email,
                            onTap: () => _sendEmail(AppStrings.email),
                            index: 1,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _buildContactCard(
                            context,
                            icon: Icons.call,
                            title: 'WhatsApp',
                            subtitle: AppStrings.whatsapp,
                            onTap: () => _openWhatsApp(AppStrings.whatsapp),
                            index: 2,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _buildContactCard(
                            context,
                            icon: Icons.location_on,
                            title: 'Location',
                            subtitle: 'View on Google Maps',
                            onTap: () => _launchUrl(AppStrings.locationUrl),
                            index: 3,
                          ),
                        ),
                      ],
                    ),
          const SizedBox(height: 64),
          Container(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlack,
              borderRadius: BorderRadius.circular(16),
            ),
            child: isMobile
                ? Column(
                    children: [
                      Text(
                        '© ${DateTime.now().year} ${AppStrings.companyName}',
                        style: AppFonts.bodySmall.copyWith(
                          color: Colors.grey[500],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.allRightsReserved,
                        style: AppFonts.bodySmall.copyWith(
                          color: Colors.grey[500],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    children: [
                      Text(
                        '© ${DateTime.now().year} ${AppStrings.companyName}',
                        style: AppFonts.bodyMedium.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                      Text(
                        '•',
                        style: AppFonts.bodyMedium.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                      Text(
                        AppStrings.allRightsReserved,
                        style: AppFonts.bodyMedium.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    String? subtitle2,
    required VoidCallback onTap,
    required int index,
  }) {
    return _ContactCard(
      icon: icon,
      title: title,
      subtitle: subtitle,
      subtitle2: subtitle2,
      onTap: onTap,
    );
  }
}

class _ContactCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? subtitle2;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.subtitle2,
    required this.onTap,
  });

  @override
  State<_ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<_ContactCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          decoration: BoxDecoration(
            color: AppTheme.primaryBlack,
            borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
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
              Icon(
                widget.icon,
                size: isMobile ? 32 : 40,
                color: AppTheme.primaryWhite,
              ),
              SizedBox(height: isMobile ? 12 : 16),
              Text(
                widget.title,
                style: AppFonts.heading5.copyWith(
                  fontSize: isMobile ? 16 : 18,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: isMobile ? 6 : 8),
              Text(
                widget.subtitle,
                style: AppFonts.bodySmall.copyWith(
                  color: Colors.grey[400],
                  fontSize: isMobile ? 11 : 14,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (widget.subtitle2 != null) ...[
                const SizedBox(height: 2),
                Text(
                  widget.subtitle2!,
                  style: AppFonts.bodySmall.copyWith(
                    color: Colors.grey[400],
                    fontSize: isMobile ? 11 : 14,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
