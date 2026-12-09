import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top brand header displaying the Malaeb emblem badge and brand wordmark.
class OnboardBrandHeader extends StatelessWidget {
  const OnboardBrandHeader({super.key, required this.brandTitle});

  final String brandTitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppDimensions.brandLogoBoxSize.r,
          height: AppDimensions.brandLogoBoxSize.r,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            AppAssets.brandBallIcon,
            width: AppDimensions.brandLogoIconSize.r,
            height: AppDimensions.brandLogoIconSize.r,
          ),
        ),
        SizedBox(width: AppDimensions.spaceXs.w),
        Flexible(child: Text(brandTitle, style: AppTextStyles.brandTitle)),
      ],
    );
  }
}

