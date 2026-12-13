import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malaeb/features/home/domain/entities/hot_offer_entity.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'hot_offer_card_footer.dart';

/// Promotional deal banner card inside the Hot Offers carousel.
class HotOfferCard extends StatelessWidget {
  const HotOfferCard({
    super.key,
    required this.offer,
    required this.bookDealLabel,
    required this.onBookDealTap,
    this.isFocused = true,
  });

  final HotOfferEntity offer;
  final String bookDealLabel;
  final VoidCallback onBookDealTap;
  final bool isFocused;

  @override
  Widget build(BuildContext context) {
    final shadow = BoxShadow(
      color: AppColors.primaryShadow,
      blurRadius: AppDimensions.offerShadowBlur.r,
      offset: Offset(0, AppDimensions.offerShadowOffsetY.h),
    );
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceMd.r),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        boxShadow: isFocused ? [shadow] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildCopy()),
              SizedBox(width: AppDimensions.spaceXs.w),
              Text(
                '-${offer.discountPercent}%',
                style: AppTextStyles.offerDiscount,
              ),
            ],
          ),
          HotOfferCardFooter(
            paymentMethod: offer.paymentMethod,
            bookDealLabel: bookDealLabel,
            onBookDealTap: onBookDealTap,
          ),
        ],
      ),
    );
  }

  Widget _buildCopy() {
    final pad = EdgeInsets.symmetric(
      horizontal: AppDimensions.offerBadgeHorizontalPadding.w,
      vertical: AppDimensions.offerBadgeVerticalPadding.h,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: pad,
          decoration: BoxDecoration(
            color: AppColors.overlayWhite20,
            borderRadius: BorderRadius.circular(AppDimensions.radiusFull.r),
          ),
          child: _copyText(offer.badge, AppTextStyles.labelBadge, 1),
        ),
        SizedBox(height: AppDimensions.offerTextGap.h),
        _copyText(offer.title, AppTextStyles.offerTitle, 2),
        _copyText(offer.subtitle, AppTextStyles.offerBody, 2),
      ],
    );
  }

  Widget _copyText(String text, TextStyle style, int maxLines) => Text(
    text,
    style: style,
    maxLines: maxLines,
    overflow: TextOverflow.ellipsis,
  );
}
