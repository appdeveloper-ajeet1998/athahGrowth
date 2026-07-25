import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ==========================
  // Brand Colors
  // ==========================

  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color lightGold = Color(0xFFF7D774);
  static const Color darkGold = Color(0xFF8C6A00);

  // ==========================
  // Backgrounds
  // ==========================

  static const Color background = Color(0xFF0A0A0A);
  static const Color secondaryBackground = Color(0xFF111111);

  static const Color card = Color(0xFF151515);
  static const Color cardDark = Color(0xFF1B1B1B);

  // ==========================
  // Text Colors
  // ==========================

  static const Color white = Colors.white;

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFBDBDBD);

  static const Color textHint = Color(0xFF757575);

  // ==========================
  // Borders
  // ==========================

  static Color goldBorder =
  primaryGold.withOpacity(.25);

  static Color cardBorder =
  Colors.white.withOpacity(.06);

  // ==========================
  // Status
  // ==========================

  static const Color success = Color(0xFF00C853);

  static const Color error = Color(0xFFE53935);

  static const Color warning = Color(0xFFFF9800);

  // ==========================
  // Service Colors
  // ==========================

  static const Color matrimonial =
  Color(0xFFE91E63);

  static const Color jobs =
  Color(0xFF4CAF50);

  static const Color advice =
  Color(0xFF2196F3);

  static const Color marketplace =
  Color(0xFFFF9800);

  static const Color referral =
  Color(0xFF9C27B0);

  static const Color kyc =
  Color(0xFF00BCD4);

  // ==========================
  // Gradients
  // ==========================

  static const LinearGradient premiumGradient =
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      lightGold,
      primaryGold,
      darkGold,
    ],
  );

  static const LinearGradient headerGradient =
  LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF000000),
      Color(0xFF2A1F0A),
    ],
  );

  static const LinearGradient darkGradient =
  LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0A0A0A),
      Color(0xFF151515),
    ],
  );

  // ==========================
  // Shadows
  // ==========================

  static List<BoxShadow> goldShadow = [
    BoxShadow(
      color: primaryGold.withOpacity(.15),
      blurRadius: 20,
      spreadRadius: 1,
      offset: const Offset(0, 6),
    ),
  ];

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(.35),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
}