import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Interactive pill dot indicators for [HotOffersCarousel].
class HotOfferBannerIndicators extends StatelessWidget {
  const HotOfferBannerIndicators({
    super.key,
    required this.count,
    required this.activeIndex,
    required this.onSelect,
  });

  final int count;
  final int activeIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    if (count <= 1) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(top: AppDimensions.spaceXxs.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(count, (index) {
          final isActive = index == activeIndex;
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onSelect(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.symmetric(
                horizontal: AppDimensions.offerIndicatorSpacing.w,
              ),
              width: isActive
                  ? AppDimensions.offerIndicatorActiveWidth.w
                  : AppDimensions.offerIndicatorSize.w,
              height: AppDimensions.offerIndicatorSize.h,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.inputBorder,
                borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
              ),
            ),
          );
        }),
      ),
    );
  }
}
