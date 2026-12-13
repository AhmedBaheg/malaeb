import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/assets/app_assets.dart';
import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';

/// Sticky footer showing selected date/time summary, price, and Book Pitch CTA.
class PitchBookingBottomBar extends StatelessWidget {
  const PitchBookingBottomBar({
    super.key,
    required this.selectedDateTimeLabel,
    required this.pricePerHour,
    required this.paymentMethod,
    required this.isBooking,
    required this.onBookTap,
  });

  final String selectedDateTimeLabel;
  final int pricePerHour;
  final String paymentMethod;
  final bool isBooking;
  final VoidCallback? onBookTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.screenHorizontalPadding.w,
        vertical: AppDimensions.headerVerticalPadding.h,
      ),
      decoration: const BoxDecoration(
        color: AppColors.inputFill,
        border: Border(
          top: BorderSide(
            color: AppColors.inputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    selectedDateTimeLabel,
                    style: AppTextStyles.labelMuted,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    l10n.pitchDetailsSummaryTotal(pricePerHour, paymentMethod),
                    style: AppTextStyles.bookingTotalPrice,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppDimensions.spaceSm.w),
            ElevatedButton(
              onPressed: isBooking ? null : onBookTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor:
                    isBooking ? AppColors.primary : null,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
                minimumSize: Size(0, AppDimensions.bookingCtaHeight.h),
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.spaceMd.w,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
                ),
              ),
              child: isBooking
                  ? SizedBox(
                      width: AppDimensions.buttonIconSize.r,
                      height: AppDimensions.buttonIconSize.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.textPrimary,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppAssets.cashPaymentIcon,
                          width: AppDimensions.buttonIconSize.r,
                          height: AppDimensions.buttonIconSize.r,
                          color: AppColors.textPrimary,
                        ),
                        SizedBox(width: AppDimensions.spaceXs.w),
                        Text(
                          l10n.pitchDetailsBookPitch,
                          style: AppTextStyles.button,
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
