import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header bar for auth screens supporting brand-only and back-button modes.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.brandTitle, this.onBackPressed});

  final String brandTitle;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    final hasBack = onBackPressed != null;
    final boxSize = hasBack
        ? AppDimensions.registerLogoBoxSize.r
        : AppDimensions.authLogoBoxSize.r;
    final logoGap = hasBack
        ? AppDimensions.spaceXxs.w
        : AppDimensions.spaceXs.w;

    final brandLockup = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            AppAssets.brandBallIcon,
            width: AppDimensions.authLogoIconSize.r,
            height: AppDimensions.authLogoIconSize.r,
          ),
        ),
        SizedBox(width: logoGap),
        Text(brandTitle, style: AppTextStyles.brandTitleDark),
      ],
    );

    if (!hasBack) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: brandLockup,
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: onBackPressed,
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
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
        brandLockup,
      ],
    );
  }
}
