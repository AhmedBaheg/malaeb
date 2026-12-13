import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_photo_image.dart';

class PitchPhotoThumbnail extends StatelessWidget {
  const PitchPhotoThumbnail({
    super.key,
    required this.path,
    required this.isSelected,
    required this.onTap,
  });

  final String path;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
      child: Container(
        height: AppDimensions.pitchThumbnailHeight.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.inputBorder,
            width: isSelected ? 2 : AppDimensions.inputBorderWidth,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(
            (AppDimensions.radiusSm - 2).r,
          ),
          child: PitchPhotoImage(path: path),
        ),
      ),
    );
  }
}
