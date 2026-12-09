import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/player_profile.dart';

/// Card displaying player avatar placeholder, name, phone number, and role badge.
class ProfileIdentityCard extends StatelessWidget {
  const ProfileIdentityCard({super.key, required this.profile});

  final PlayerProfile profile;

  @override
  Widget build(BuildContext context) {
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: AppDimensions.profileAvatarSize.r,
            height: AppDimensions.profileAvatarSize.r,
            decoration: BoxDecoration(
              color: AppColors.inputFill,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary,
                width: AppDimensions.profileAvatarBorderWidth,
              ),
            ),
          ),
          SizedBox(width: AppDimensions.spaceMd.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  profile.fullName,
                  style: AppTextStyles.bookingTotalPrice,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppDimensions.spaceXxs.h),
                Text(
                  profile.phoneNumber,
                  style: AppTextStyles.monoMuted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppDimensions.spaceXs.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.offerBadgeHorizontalPadding.w,
                    vertical: AppDimensions.offerBadgeVerticalPadding.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cashIconMint,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusFull.r,
                    ),
                  ),
                  child: Text(
                    profile.roleAreaBadge,
                    style: AppTextStyles.labelGreen,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
