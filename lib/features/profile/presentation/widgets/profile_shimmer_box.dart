import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Rounded placeholder block used inside [ProfileLoadingView] shimmer skeletons.
class ProfileShimmerBox extends StatelessWidget {
  const ProfileShimmerBox({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.radius,
  });

  final double width;
  final double height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(radius ?? AppDimensions.radiusLg.r),
      ),
    );
  }
}
