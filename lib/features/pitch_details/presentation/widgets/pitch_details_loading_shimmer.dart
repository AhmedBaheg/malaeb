import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Shimmer skeleton placeholder rendered during [PitchDetailsLoading].
class PitchDetailsLoadingShimmer extends StatelessWidget {
  const PitchDetailsLoadingShimmer({super.key});

  Widget _box({double? width, required double height, double radius = 14}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.screenHorizontalPadding.w,
              vertical: AppDimensions.headerVerticalPadding.h,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _box(
                      width: AppDimensions.backButtonSize.r,
                      height: AppDimensions.backButtonSize.r,
                      radius: AppDimensions.radiusFull.r,
                    ),
                    SizedBox(width: AppDimensions.spaceSm.w),
                    _box(width: 124.w, height: 22.h, radius: 6.r),
                  ],
                ),
                _box(
                  width: AppDimensions.backButtonSize.r,
                  height: AppDimensions.backButtonSize.r,
                  radius: AppDimensions.radiusFull.r,
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(AppDimensions.screenHorizontalPadding.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(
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
                          child: _box(
                            height: AppDimensions.pitchThumbnailHeight.h,
                            radius: AppDimensions.radiusSm.r,
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: AppDimensions.spaceLg.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _box(width: 190.w, height: 28.h, radius: 6.r),
                      _box(width: 78.w, height: 18.h, radius: 6.r),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceXs.h),
                  _box(width: 260.w, height: 16.h, radius: 6.r),
                  SizedBox(height: AppDimensions.spaceLg.h),
                  _box(width: 150.w, height: 24.h, radius: 6.r),
                  SizedBox(height: AppDimensions.spaceSm.h),
                  Row(
                    children: List.generate(4, (index) {
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: index < 3 ? AppDimensions.spaceXs.w : 0,
                          ),
                          child: _box(
                            height: AppDimensions.dateOptionHeight.h,
                            radius: AppDimensions.radiusSm.r,
                          ),
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: AppDimensions.spaceLg.h),
                  _box(width: 140.w, height: 24.h, radius: 6.r),
                  SizedBox(height: AppDimensions.spaceSm.h),
                  Row(
                    children: [
                      Expanded(
                        child: _box(
                          height: AppDimensions.timeSlotHeight.h,
                          radius: AppDimensions.radiusSm.r,
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceXs.w),
                      Expanded(
                        child: _box(
                          height: AppDimensions.timeSlotHeight.h,
                          radius: AppDimensions.radiusSm.r,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceXs.h),
                  Row(
                    children: [
                      Expanded(
                        child: _box(
                          height: AppDimensions.timeSlotHeight.h,
                          radius: AppDimensions.radiusSm.r,
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceXs.w),
                      Expanded(
                        child: _box(
                          height: AppDimensions.timeSlotHeight.h,
                          radius: AppDimensions.radiusSm.r,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceLg.h),
                  _box(
                    width: double.infinity,
                    height: 78.h,
                    radius: AppDimensions.radiusLg.r,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
