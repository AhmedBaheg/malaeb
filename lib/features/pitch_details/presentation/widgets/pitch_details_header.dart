import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:malaeb/core/assets/app_assets.dart';
import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';

/// Contextual top header with back navigation, title, and venue chat button.
class PitchDetailsHeader extends StatelessWidget {
  const PitchDetailsHeader({
    super.key,
    required this.title,
    required this.onBackTap,
    required this.onChatTap,
  });

  final String title;
  final VoidCallback onBackTap;
  final VoidCallback onChatTap;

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
                InkWell(
                  onTap: onBackTap,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusFull.r,
                  ),
                  child: Container(
                    width: AppDimensions.backButtonSize.r,
                    height: AppDimensions.backButtonSize.r,
                    decoration: BoxDecoration(
                      color: AppColors.inputFill,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.inputBorder,
                        width: AppDimensions.inputBorderWidth,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      AppAssets.arrowBackIcon,
                      width: AppDimensions.backIconSize.r,
                      height: AppDimensions.backIconSize.r,
                      matchTextDirection: true,
                    ),
                  ),
                ),
                SizedBox(width: AppDimensions.spaceSm.w),
                Flexible(
                  child: Text(
                    title,
                    style: AppTextStyles.brandTitleDark,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onChatTap,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
            child: Container(
              width: AppDimensions.backButtonSize.r,
              height: AppDimensions.backButtonSize.r,
              decoration: const BoxDecoration(
                color: AppColors.chatIconBackground,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                AppAssets.navChatIcon,
                width: AppDimensions.inputIconSize.r,
                height: AppDimensions.inputIconSize.r,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
