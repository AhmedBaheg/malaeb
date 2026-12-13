import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_shimmer_box.dart';

class PitchDetailsShimmerMedia extends StatelessWidget {
  const PitchDetailsShimmerMedia({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PitchShimmerBox(
          width: double.infinity,
          height: AppDimensions.pitchDetailsHeroHeight.h,
          radius: AppDimensions.radiusLg.r,
        ),
        SizedBox(height: AppDimensions.spaceXs.h),
        Row(
          children: List.generate(3, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index < 2 ? AppDimensions.spaceXs.w : 0,
                ),
                child: PitchShimmerBox(
                  width: double.infinity,
                  height: AppDimensions.pitchThumbnailHeight.h,
                  radius: AppDimensions.radiusSm.r,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
