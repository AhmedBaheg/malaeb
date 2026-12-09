import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/player_profile.dart';

/// Upcoming booking section with venue details, cash badge, and chat trigger.
class ProfileUpcomingBookingCard extends StatelessWidget {
  const ProfileUpcomingBookingCard({
    super.key,
    required this.booking,
    required this.onMessageVenueTap,
  });

  final UpcomingBooking booking;
  final VoidCallback onMessageVenueTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.profileUpcomingBookingTitle,
          style: AppTextStyles.brandTitleDark,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppDimensions.spaceMd.r),
          decoration: BoxDecoration(
            color: AppColors.inputFill,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
            border: Border.all(
              color: AppColors.inputBorder,
              width: AppDimensions.inputBorderWidth,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.venueName,
                          style: AppTextStyles.cardTitle,
                        ),
                        Text(
                          booking.scheduleLabel,
                          style: AppTextStyles.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppDimensions.spaceXs.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.offerBadgeHorizontalPadding.w,
                      vertical: AppDimensions.badgeVerticalPadding.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.cashIconMint,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusFull.r,
                      ),
                    ),
                    child: Text(
                      booking.paymentBadge,
                      style: AppTextStyles.labelGreen,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppDimensions.spaceXs.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: AppDimensions.spaceXs.h),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: AppColors.inputBorder,
                      width: AppDimensions.inputBorderWidth,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.profileDueAtGate(booking.priceEgp),
                        style: AppTextStyles.cardPrice,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: AppDimensions.spaceXs.w),
                    InkWell(
                      onTap: onMessageVenueTap,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusSm.r,
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppDimensions.spaceXxs.h,
                        ),
                        child: Text(
                          l10n.profileMessageVenue,
                          style: AppTextStyles.linkSmall,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
