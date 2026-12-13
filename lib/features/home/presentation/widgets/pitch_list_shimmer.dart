import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Skeleton cards shown while a newly selected pitch category is loading.
class PitchListShimmer extends StatelessWidget {
  const PitchListShimmer({super.key, this.itemCount = 2});

  final int itemCount;

  Widget _placeholder({
    double? width,
    required double height,
    double radius = 8,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(radius.r),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        border: Border.all(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _placeholder(
            width: double.infinity,
            height: AppDimensions.pitchImageHeight.h,
            radius: 0,
          ),
          Padding(
            padding: EdgeInsets.all(AppDimensions.spaceMd.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: _placeholder(height: 17.h, width: 150.w)),
                    SizedBox(width: AppDimensions.spaceSm.w),
                    _placeholder(height: 17.h, width: 62.w),
                  ],
                ),
                SizedBox(height: AppDimensions.spaceXs.h),
                _placeholder(height: 12.h, width: 190.w),
                SizedBox(height: AppDimensions.spaceSm.h),
                Container(
                  height: AppDimensions.inputBorderWidth,
                  color: AppColors.shimmerBase,
                ),
                SizedBox(height: AppDimensions.spaceSm.h),
                Row(
                  children: [
                    Expanded(child: _placeholder(height: 13.h, width: 130.w)),
                    SizedBox(width: AppDimensions.spaceSm.w),
                    _placeholder(height: 13.h, width: 48.w),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Column(
        children: List.generate(itemCount, (index) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: index == itemCount - 1 ? 0 : AppDimensions.spaceSm.h,
            ),
            child: _buildCard(),
          );
        }),
      ),
    );
  }
}
