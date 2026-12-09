import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Rounded card row for profile account actions (e.g. Saved Pitches, Sign Out).
class ProfileActionTile extends StatelessWidget {
  const ProfileActionTile({
    super.key,
    required this.iconPath,
    required this.label,
    required this.onTap,
    this.iconSize = AppDimensions.inputIconSize,
    this.isDestructive = false,
  });

  final String iconPath;
  final String label;
  final VoidCallback onTap;
  final double iconSize;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final textColor = isDestructive ? AppColors.danger : AppColors.textDark;
    final chevronColor =
        isDestructive ? AppColors.danger : AppColors.textMuted;

    return Material(
      color: AppColors.inputFill,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppDimensions.spaceMd.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
            border: Border.all(
              color: AppColors.inputBorder,
              width: AppDimensions.inputBorderWidth,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: AppDimensions.inputIconSize.r,
                      height: AppDimensions.inputIconSize.r,
                      child: Center(
                        child: SvgPicture.asset(
                          iconPath,
                          width: iconSize.r,
                          height: iconSize.r,
                        ),
                      ),
                    ),
                    SizedBox(width: AppDimensions.spaceSm.w),
                    Flexible(
                      child: Text(
                        label,
                        style: AppTextStyles.cardTitle.copyWith(
                          color: textColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.spaceXs.w),
              SvgPicture.asset(
                AppAssets.chevronRightIcon,
                width: AppDimensions.profileChevronSize.r,
                height: AppDimensions.profileChevronSize.r,
                matchTextDirection: true,
                colorFilter: ColorFilter.mode(chevronColor, BlendMode.srcIn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
