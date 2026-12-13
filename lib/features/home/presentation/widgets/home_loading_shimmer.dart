import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Shimmer skeleton placeholder rendered while [HomeLoadingState] is active.
class HomeLoadingShimmer extends StatelessWidget {
  const HomeLoadingShimmer({super.key});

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
                      width: AppDimensions.authLogoBoxSize.r,
                      height: AppDimensions.authLogoBoxSize.r,
                      radius: AppDimensions.radiusMd.r,
                    ),
                    SizedBox(width: AppDimensions.spaceXs.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _box(width: 72.w, height: 18.h, radius: 6.r),
                        SizedBox(height: AppDimensions.spaceXxs.h),
                        _box(width: 96.w, height: 12.h, radius: 6.r),
                      ],
                    ),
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
              padding: EdgeInsets.fromLTRB(
                AppDimensions.screenHorizontalPadding.w,
                AppDimensions.spaceMd.h,
                AppDimensions.screenHorizontalPadding.w,
                AppDimensions.spaceLg.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _box(width: 110.w, height: 22.h, radius: 6.r),
                      _box(width: 76.w, height: 14.h, radius: 6.r),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceSm.h),
                  _box(
                    width: double.infinity,
                    height: 165.h,
                    radius: AppDimensions.radiusLg.r,
                  ),
                  SizedBox(height: AppDimensions.spaceLg.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _box(width: 136.w, height: 22.h, radius: 6.r),
                      _box(width: 60.w, height: 14.h, radius: 6.r),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceSm.h),
                  Row(
                    children: [
                      Expanded(
                        child: _box(
                          height: AppDimensions.chipMinHeight.h,
                          radius: AppDimensions.radiusFull.r,
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceXs.w),
                      Expanded(
                        child: _box(
                          height: AppDimensions.chipMinHeight.h,
                          radius: AppDimensions.radiusFull.r,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppDimensions.spaceSm.h),
                  _box(
                    width: double.infinity,
                    height: 265.h,
                    radius: AppDimensions.radiusLg.r,
                  ),
                  SizedBox(height: AppDimensions.spaceSm.h),
                  _box(
                    width: double.infinity,
                    height: 265.h,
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
