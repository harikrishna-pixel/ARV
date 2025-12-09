import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

import 'app_theme.dart';

class AppFonts {
  // Primary Font Family - Modern and Clean
  static String primaryFont = 'Inter';

  // Heading Styles
  static TextStyle get heading1 {
    return GoogleFonts.poppins(
      fontSize: 64,
      fontWeight: FontWeight.bold,
      color: AppTheme.primaryWhite,
      height: 1.2,
      letterSpacing: -1.5,
    );
  }

  static TextStyle get heading2 {
    return GoogleFonts.poppins(
      fontSize: 48,
      fontWeight: FontWeight.bold,
      color: AppTheme.primaryWhite,
      height: 1.3,
      letterSpacing: -1,
    );
  }

  static TextStyle get heading3 {
    return GoogleFonts.poppins(
      fontSize: 36,
      fontWeight: FontWeight.w600,
      color: AppTheme.primaryWhite,
      height: 1.4,
      letterSpacing: -0.5,
    );
  }

  static TextStyle get heading4 {
    return GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: AppTheme.primaryWhite,
      height: 1.4,
    );
  }

  static TextStyle get heading5 {
    return GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: AppTheme.primaryWhite,
      height: 1.5,
    );
  }

  // Body Styles
  static TextStyle get bodyLarge {
    return GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.normal,
      color: AppTheme.primaryWhite,
      height: 1.6,
    );
  }

  static TextStyle get bodyMedium {
    return GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: AppTheme.primaryWhite,
      height: 1.6,
    );
  }

  static TextStyle get bodySmall {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: Colors.grey[400]!,
      height: 1.5,
    );
  }

  // Button Styles
  static TextStyle get buttonLarge {
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: AppTheme.primaryWhite,
      letterSpacing: 0.5,
    );
  }

  static TextStyle get buttonMedium {
    return GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: AppTheme.primaryWhite,
      letterSpacing: 0.5,
    );
  }

  // Caption Styles
  static TextStyle get caption {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: Colors.grey[500]!,
      height: 1.4,
    );
  }
}

