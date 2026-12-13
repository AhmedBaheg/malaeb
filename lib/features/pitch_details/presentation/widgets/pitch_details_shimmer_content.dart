import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_shimmer_booking.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_shimmer_media.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_shimmer_summary.dart';

class PitchDetailsShimmerContent extends StatelessWidget {
  const PitchDetailsShimmerContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(AppDimensions.screenHorizontalPadding.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PitchDetailsShimmerMedia(),
          SizedBox(height: AppDimensions.spaceLg.h),
          const PitchDetailsShimmerSummary(),
          SizedBox(height: AppDimensions.spaceLg.h),
          const PitchDetailsShimmerBooking(),
        ],
      ),
    );
  }
}
