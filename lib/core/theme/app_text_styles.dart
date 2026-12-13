import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Centralized typography definitions using Barlow Condensed, Lexend, and Fira Code.
abstract final class AppTextStyles {
  static TextStyle get brandTitle => GoogleFonts.barlowCondensed(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 28 / 24,
    color: AppColors.textPrimary,
  );

  static TextStyle get brandTitleDark => GoogleFonts.barlowCondensed(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 28 / 24,
    color: AppColors.textDark,
  );

  static TextStyle get splashTitle => GoogleFonts.barlowCondensed(
    fontSize: 44.sp,
    fontWeight: FontWeight.w700,
    height: 1.0,
    color: AppColors.textPrimary,
  );

  static TextStyle get splashTagline => GoogleFonts.lexend(
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    height: 1.3,
    color: AppColors.textSecondary,
  );

  static TextStyle get displayHeadline => GoogleFonts.barlowCondensed(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    height: 36 / 32,
    color: AppColors.textPrimary,
  );

  static TextStyle get headingLarge => GoogleFonts.barlowCondensed(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    color: AppColors.textDark,
  );

  static TextStyle get offerDiscount => GoogleFonts.barlowCondensed(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    color: AppColors.textPrimary,
  );

  static TextStyle get offerTitle => GoogleFonts.lexend(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    height: 26 / 20,
    color: AppColors.textPrimary,
  );

  static TextStyle get cardTitle => GoogleFonts.lexend(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    color: AppColors.textDark,
  );

  static TextStyle get cardTitleLight => GoogleFonts.lexend(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodyLarge => GoogleFonts.lexend(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColors.textSecondary,
  );

  static TextStyle get bodyMedium => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.textMuted,
  );

  static TextStyle get offerBody => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.offerSubtitle,
  );

  static TextStyle get cardPrice => GoogleFonts.firaCode(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    color: AppColors.primary,
  );

  static TextStyle get slotTextDark => GoogleFonts.firaCode(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    color: AppColors.textDark,
  );

  static TextStyle get monoMuted => GoogleFonts.firaCode(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    color: AppColors.textMuted,
  );

  static TextStyle get slotTextLight => GoogleFonts.firaCode(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    color: AppColors.textPrimary,
  );

  static TextStyle get slotTextBooked => GoogleFonts.firaCode(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    color: AppColors.textMuted,
    decoration: TextDecoration.lineThrough,
    decorationColor: AppColors.textMuted,
  );

  static TextStyle get bookingTotalPrice => GoogleFonts.lexend(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    height: 26 / 20,
    color: AppColors.textDark,
  );

  static TextStyle get labelBadge => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.textPrimary,
  );

  static TextStyle get inputLabel => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.textDark,
  );

  static TextStyle get labelMuted => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.textMuted,
  );

  static TextStyle get labelGreen => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.badgeGreen,
  );

  static TextStyle get inputText => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
  );

  static TextStyle get outgoingMessageText => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.textPrimary,
  );

  static TextStyle get incomingMessageText => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.textDark,
  );

  static TextStyle get inputHint => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle get linkSmall => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.primary,
  );

  static TextStyle get linkMedium => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    color: AppColors.primary,
  );

  static TextStyle get button => GoogleFonts.lexend(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    color: AppColors.textPrimary,
  );

  static TextStyle get navLabelSelected => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.primary,
  );

  static TextStyle get navLabelUnselected => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    color: AppColors.textMuted,
  );

  static TextStyle get bookingDialogTitle => GoogleFonts.barlowCondensed(
    fontSize: 25.sp,
    fontWeight: FontWeight.w700,
    height: 34 / 25,
    color: AppColors.textDark,
  );

  static TextStyle get bookingDialogSubtitle => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
    color: AppColors.textMuted,
  );

  static TextStyle get bookingSummaryLabel => GoogleFonts.lexend(
    fontSize: 10.sp,
    fontWeight: FontWeight.w700,
    height: 18 / 10,
    color: AppColors.primary,
  );

  static TextStyle get bookingVenueName => GoogleFonts.lexend(
    fontSize: 17.sp,
    fontWeight: FontWeight.w700,
    height: 23 / 17,
    color: AppColors.textDark,
  );

  static TextStyle get bookingDateTime => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    height: 21 / 12,
    color: AppColors.textMuted,
  );

  static TextStyle get bookingMetaLabel => GoogleFonts.lexend(
    fontSize: 10.sp,
    fontWeight: FontWeight.w600,
    height: 18 / 10,
    color: AppColors.textSubtle,
  );

  static TextStyle get bookingMetaValue => GoogleFonts.lexend(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 12,
    color: AppColors.textDark,
  );

  static TextStyle get bookingAmountValue => GoogleFonts.lexend(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    height: 24 / 16,
    color: AppColors.primary,
  );

  static TextStyle get bookingPaymentValue => GoogleFonts.lexend(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 13,
    color: AppColors.textDark,
  );

  static TextStyle get bookingFootnote => GoogleFonts.lexend(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 10,
    color: AppColors.textSubtle,
  );
}
