import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_shimmer_box.dart';


class PitchDetailsShimmerSummary extends StatelessWidget {
  const PitchDetailsShimmerSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PitchShimmerBox(width: 190.w, height: 28.h),
            PitchShimmerBox(width: 78.w, height: 18.h),
          ],
        ),
        SizedBox(height: AppDimensions.spaceXs.h),
        PitchShimmerBox(width: 260.w, height: 16.h),
      ],
    );
  }
}
