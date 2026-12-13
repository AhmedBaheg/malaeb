import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_shimmer_box.dart';

class PitchDetailsShimmerBooking extends StatelessWidget {
  const PitchDetailsShimmerBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PitchShimmerBox(width: 150.w, height: 24.h),
        SizedBox(height: AppDimensions.spaceSm.h),
        _buildDateRow(),
        SizedBox(height: AppDimensions.spaceLg.h),
        PitchShimmerBox(width: 140.w, height: 24.h),
        SizedBox(height: AppDimensions.spaceSm.h),
        _buildSlotRows(),
        SizedBox(height: AppDimensions.spaceLg.h),
        PitchShimmerBox(
          width: double.infinity,
          height: 78.h,
          radius: AppDimensions.radiusLg.r,
        ),
      ],
    );
  }

  Widget _buildDateRow() {
    return Row(
      children: List.generate(4, (index) {
        return Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              end: index < 3 ? AppDimensions.spaceXs.w : 0,
            ),
            child: PitchShimmerBox(
              width: double.infinity,
              height: AppDimensions.dateOptionHeight.h,
              radius: AppDimensions.radiusSm.r,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSlotRows() {
    return Column(
      children: [
        _buildSlotRow(),
        SizedBox(height: AppDimensions.spaceXs.h),
        _buildSlotRow(),
      ],
    );
  }

  Widget _buildSlotRow() {
    return Row(
      children: [
        Expanded(
          child: PitchShimmerBox(
            width: double.infinity,
            height: AppDimensions.timeSlotHeight.h,
            radius: AppDimensions.radiusSm.r,
          ),
        ),
        SizedBox(width: AppDimensions.spaceXs.w),
        Expanded(
          child: PitchShimmerBox(
            width: double.infinity,
            height: AppDimensions.timeSlotHeight.h,
            radius: AppDimensions.radiusSm.r,
          ),
        ),
      ],
    );
  }
}
