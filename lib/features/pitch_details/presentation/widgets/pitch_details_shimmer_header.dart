import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_shimmer_box.dart';

class PitchDetailsShimmerHeader extends StatelessWidget {
  const PitchDetailsShimmerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.screenHorizontalPadding.w,
        vertical: AppDimensions.headerVerticalPadding.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              PitchShimmerBox(
                width: AppDimensions.backButtonSize.r,
                height: AppDimensions.backButtonSize.r,
                radius: AppDimensions.radiusFull.r,
              ),
              SizedBox(width: AppDimensions.spaceSm.w),
              PitchShimmerBox(width: 124.w, height: 22.h, radius: 6.r),
            ],
          ),
          PitchShimmerBox(
            width: AppDimensions.backButtonSize.r,
            height: AppDimensions.backButtonSize.r,
            radius: AppDimensions.radiusFull.r,
          ),
        ],
      ),
    );
  }
}
