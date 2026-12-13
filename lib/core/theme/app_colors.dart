import 'package:flutter/material.dart';

/// Centralized color palette and gradient tokens for MALAEB.
abstract final class AppColors {
  static const Color primary = Color(0xFF932C17);
  static const Color primaryShadow = Color(0x47932C17);
  static const Color badgeGreen = Color(0xFF006D30);
  static const Color splashProgress = Color(0xFFC83E21);
  static const Color splashTrack = Color(0x55FFFFFF);
  static const Color background = Color(0xFF3B2D2B);
  static const Color lightBackground = Color(0xFFFFF8F6);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFFFEDE9);
  static const Color offerSubtitle = Color(0xFFFFE2DC);
  static const Color textDark = Color(0xFF241916);
  static const Color textMuted = Color(0xFF58423D);

  static const Color inputFill = Color(0xFFFFFFFF);
  static const Color inputBorder = Color(0xFFDFC0B9);
  static const Color overlayWhite20 = Color(0x33FFFFFF);
  static const Color error = Color(0xFFB3261E);
  static const Color danger = Color(0xFFBA1A1A);
  static const Color warning = Color(0xFFB45309);
  static const Color snackBarSurface = Color(0xFF241916);
  static const Color shimmerBase = Color(0xFFEDE0DD);
  static const Color shimmerHighlight = Color(0xFFFFF8F6);
  static const Color chatIconBackground = Color(0xFFFFE9E5);
  static const Color bookedSlotFill = Color(0xFFFAE3DF);
  static const Color paymentCardFill = Color(0xFFFFF0EE);
  static const Color cashIconMint = Color(0xFF92F5A4);
  static const Color successCircle = Color(0xFFE0F7E6);
  static const Color textSubtle = Color(0xFF877066);
  static const Color dialogBarrier = Color(0x801A1412);
  static const Color dialogShadow = Color(0x421A0A06);

  static const Color glassFill = Color(0x26FFFFFF);
  static const Color glassBorder = Color(0x4DFFFFFF);

  static const Color scrimTop = Color(0xB3000000);
  static const Color scrimMiddle = Color(0x40000000);
  static const Color scrimBottom = Color(0xE6000000);

  static const LinearGradient heroScrimGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [scrimTop, scrimMiddle, scrimBottom],
    stops: [0.0, 0.5, 1.0],
  );
}
