import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/upcoming_booking_entity.dart';

/// Card displaying the player's next upcoming booking and venue chat action.
class ProfileUpcomingBookingCard extends StatelessWidget {
  const ProfileUpcomingBookingCard({
    super.key,
    required this.booking,
    required this.onMessageVenueTap,
  });

  final UpcomingBookingEntity booking;
  final VoidCallback? onMessageVenueTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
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
                      booking.pitchName,
                      style: AppTextStyles.cardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: AppDimensions.spaceXxs.h),
                    Text(
                      '${booking.date} • ${booking.slotTime}',
                      style: AppTextStyles.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                  booking.paymentMethod,
                  style: AppTextStyles.labelGreen,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.spaceSm.h),
          Divider(
            height: AppDimensions.inputBorderWidth,
            thickness: AppDimensions.inputBorderWidth,
            color: AppColors.inputBorder,
          ),
          SizedBox(height: AppDimensions.spaceSm.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  l10n.profileDueAtGate(booking.amountDue.round()),
                  style: AppTextStyles.cardPrice,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppDimensions.spaceXs.w),
              InkWell(
                onTap: onMessageVenueTap,
                borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceXs.w,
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
        ],
      ),
    );
  }
}
