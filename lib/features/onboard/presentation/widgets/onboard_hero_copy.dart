import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Displays the pitch category pill badge, hero headline, and description.
class OnboardHeroCopy extends StatelessWidget {
  const OnboardHeroCopy({
    super.key,
    required this.badgeLabel,
    required this.headline,
    required this.subtitle,
  });

  final String badgeLabel;
  final String headline;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.badgeHorizontalPadding.w,
            vertical: AppDimensions.badgeVerticalPadding.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.badgeGreen,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
          ),
          child: Text(badgeLabel, style: AppTextStyles.labelBadge),
        ),
        SizedBox(height: AppDimensions.spaceXs.h),
        Text(headline, style: AppTextStyles.displayHeadline),
        SizedBox(height: AppDimensions.spaceXs.h),
        Text(subtitle, style: AppTextStyles.bodyLarge),
      ],
    );
  }
}

