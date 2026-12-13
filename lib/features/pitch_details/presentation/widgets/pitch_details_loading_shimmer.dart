import 'package:flutter/material.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_shimmer_content.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_shimmer_header.dart';
import 'package:shimmer/shimmer.dart';

import 'package:malaeb/core/theme/app_colors.dart';

class PitchDetailsLoadingShimmer extends StatelessWidget {
  const PitchDetailsLoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Column(
        children: [
          const PitchDetailsShimmerHeader(),
          const Expanded(child: PitchDetailsShimmerContent()),
        ],
      ),
    );
  }
}
