import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../manager/hot_offer_bloc/hot_offer_bloc.dart';
import '../manager/hot_offer_bloc/hot_offer_event.dart';

/// Loading shimmer and retry error banner for [HotOffersSection].
class HotOffersStatusView extends StatelessWidget {
  const HotOffersStatusView.loading({super.key}) : errorMessage = null;

  const HotOffersStatusView.error({
    super.key,
    required String this.errorMessage,
  });

  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppDimensions.radiusLg.r);
    if (errorMessage == null) {
      return Shimmer.fromColors(
        baseColor: AppColors.shimmerBase,
        highlightColor: AppColors.shimmerHighlight,
        child: Container(
          width: double.infinity,
          height: AppDimensions.offerLoadingHeight.h,
          decoration: BoxDecoration(
            color: AppColors.shimmerBase,
            borderRadius: radius,
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceMd.r),
      decoration: BoxDecoration(
        color: AppColors.paymentCardFill,
        borderRadius: radius,
        border: Border.all(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      child: Row(
        children: [
          Expanded(child: Text(errorMessage!, style: AppTextStyles.bodyMedium)),
          IconButton(
            onPressed: () =>
                context.read<HotOfferBloc>().add(const HotOffersStarted()),
            icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
