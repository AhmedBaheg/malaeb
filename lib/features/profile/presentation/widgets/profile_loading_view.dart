import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import 'profile_shimmer_box.dart';
import 'profile_top_header.dart';

class ProfileLoadingView extends StatelessWidget {
  const ProfileLoadingView({super.key, this.onEditTap});

  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          ProfileTopHeader(onEditTap: onEditTap),
          Expanded(
            child: Shimmer.fromColors(
              baseColor: AppColors.shimmerBase,
              highlightColor: AppColors.shimmerHighlight,
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenHorizontalPadding.w,
                  vertical: AppDimensions.spaceLg.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProfileShimmerBox(height: 98.h),
                    SizedBox(height: AppDimensions.spaceLg.h),
                    Row(
                      children: [
                        Expanded(
                          child: ProfileShimmerBox(
                            height: AppDimensions.profileStatCardMinHeight.h,
                          ),
                        ),
                        SizedBox(width: AppDimensions.spaceSm.w),
                        Expanded(
                          child: ProfileShimmerBox(
                            height: AppDimensions.profileStatCardMinHeight.h,
                          ),
                        ),
                        SizedBox(width: AppDimensions.spaceSm.w),
                        Expanded(
                          child: ProfileShimmerBox(
                            height: AppDimensions.profileStatCardMinHeight.h,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppDimensions.spaceLg.h),
                    ProfileShimmerBox(
                      width: 156.w,
                      height: 24.h,
                      radius: AppDimensions.radiusSm.r,
                    ),
                    SizedBox(height: AppDimensions.spaceSm.h),
                    ProfileShimmerBox(height: 128.h),
                    SizedBox(height: AppDimensions.spaceLg.h),
                    ProfileShimmerBox(height: 58.h),
                    SizedBox(height: AppDimensions.spaceXs.h),
                    ProfileShimmerBox(height: 58.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
