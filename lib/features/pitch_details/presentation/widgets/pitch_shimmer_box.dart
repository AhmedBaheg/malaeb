import 'package:flutter/material.dart';

import 'package:malaeb/core/theme/app_colors.dart';

class PitchShimmerBox extends StatelessWidget {
  const PitchShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 6,
  });

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
