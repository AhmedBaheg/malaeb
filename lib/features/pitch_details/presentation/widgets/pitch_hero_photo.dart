import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_photo_image.dart';

class PitchHeroPhoto extends StatelessWidget {
  const PitchHeroPhoto({
    super.key,
    required this.path,
    required this.badgeLabel,
  });

  final String path;
  final String badgeLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppDimensions.pitchDetailsHeroHeight.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        border: Border.all(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PitchPhotoImage(path: path),
          PositionedDirectional(
            top: AppDimensions.spaceSm.h,
            start: AppDimensions.spaceSm.w,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.badgeHorizontalPadding.w,
                vertical: AppDimensions.badgeVerticalPadding.h,
              ),
              decoration: BoxDecoration(
                color: AppColors.badgeGreen,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radiusFull.r,
                ),
              ),
              child: Text(badgeLabel, style: AppTextStyles.labelBadge),
            ),
          ),
        ],
      ),
    );
  }
}
