import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top app header displaying the brand emblem, active city, and profile trigger.
class HomeTopHeader extends StatelessWidget {
  const HomeTopHeader({
    super.key,
    required this.brandTitle,
    required this.cityLabel,
    required this.onProfileTap,
  });

  final String brandTitle;
  final String cityLabel;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.screenHorizontalPadding.w,
        vertical: AppDimensions.headerVerticalPadding.h,
      ),
      decoration: const BoxDecoration(
        color: AppColors.lightBackground,
        border: Border(
          bottom: BorderSide(
            color: AppColors.inputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: AppDimensions.authLogoBoxSize.r,
                  height: AppDimensions.authLogoBoxSize.r,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMd.r,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    AppAssets.brandBallIcon,
                    width: AppDimensions.authLogoIconSize.r,
                    height: AppDimensions.authLogoIconSize.r,
                  ),
                ),
                SizedBox(width: AppDimensions.spaceXs.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        brandTitle,
                        style: AppTextStyles.brandTitleDark.copyWith(
                          height: 1.0,
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppAssets.locationIcon,
                            width: AppDimensions.locationIconSize.r,
                            height: AppDimensions.locationIconSize.r,
                          ),
                          SizedBox(width: AppDimensions.spaceXxs.w),
                          Flexible(
                            child: Text(
                              cityLabel,
                              style: AppTextStyles.labelMuted,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.spaceXs.w),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
            child: Container(
              width: AppDimensions.backButtonSize.r,
              height: AppDimensions.backButtonSize.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.inputBorder,
                  width: AppDimensions.inputBorderWidth,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
