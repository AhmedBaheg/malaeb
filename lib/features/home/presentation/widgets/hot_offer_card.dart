import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/hot_offer.dart';

/// Featured promotional deal card inside the Hot Offers section.
class HotOfferCard extends StatelessWidget {
  const HotOfferCard({
    super.key,
    required this.offer,
    required this.bookDealLabel,
    required this.onBookDealTap,
  });

  final HotOffer offer;
  final String bookDealLabel;
  final VoidCallback onBookDealTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceMd.r),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.offerBadgeHorizontalPadding.w,
                        vertical: AppDimensions.offerBadgeVerticalPadding.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.overlayWhite20,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusFull.r,
                        ),
                      ),
                      child: Text(
                        offer.badgeTag,
                        style: AppTextStyles.labelBadge,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(offer.title, style: AppTextStyles.offerTitle),
                    Text(offer.subtitle, style: AppTextStyles.offerBody),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.spaceXs.w),
              Text(offer.discountLabel, style: AppTextStyles.offerDiscount),
            ],
          ),
          SizedBox(height: AppDimensions.spaceSm.h),
          Container(
            padding: EdgeInsets.only(top: AppDimensions.spaceXs.h),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.overlayWhite20,
                  width: AppDimensions.inputBorderWidth,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    offer.paymentNote,
                    style: AppTextStyles.offerBody,
                  ),
                ),
                InkWell(
                  onTap: onBookDealTap,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.dealButtonHorizontalPadding.w,
                      vertical: AppDimensions.dealButtonVerticalPadding.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.inputFill,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusMd.r,
                      ),
                    ),
                    child: Text(bookDealLabel, style: AppTextStyles.linkMedium),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
