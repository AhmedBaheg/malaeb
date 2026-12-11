import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Interactive pitch photo preview with category badge and 3 selectable thumbs.
class PitchPhotosGallery extends StatelessWidget {
  const PitchPhotosGallery({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.badgeLabel,
    required this.onPhotoSelected,
  });

  final List<String> images;
  final int selectedIndex;
  final String badgeLabel;
  final ValueChanged<int> onPhotoSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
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
              Image.asset(images[selectedIndex], fit: BoxFit.cover),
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
        ),
        SizedBox(height: AppDimensions.spaceXs.h),
        Row(
          children: List.generate(images.length, (index) {
            final isSelected = index == selectedIndex;
            return Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index < images.length - 1 ? AppDimensions.spaceXs.w : 0,
                ),
                child: InkWell(
                  onTap: () => onPhotoSelected(index),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
                  child: Container(
                    height: AppDimensions.pitchThumbnailHeight.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusSm.r,
                      ),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.inputBorder,
                        width: isSelected
                            ? 2.0
                            : AppDimensions.inputBorderWidth,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        (AppDimensions.radiusSm - 2).r,
                      ),
                      child: Image.asset(images[index], fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
