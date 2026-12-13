import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Footer strip inside [HotOfferCard] showing payment info and the deal CTA button.
class HotOfferCardFooter extends StatelessWidget {
  const HotOfferCardFooter({
    super.key,
    required this.paymentMethod,
    required this.bookDealLabel,
    required this.onBookDealTap,
  });

  final String paymentMethod;
  final String bookDealLabel;
  final VoidCallback onBookDealTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: AppDimensions.spaceSm.h),
      child: Container(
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
                "Pay $paymentMethod at venue",
                style: AppTextStyles.offerBody,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: AppDimensions.spaceXs.w),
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
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd.r),
                ),
                child: Text(bookDealLabel, style: AppTextStyles.linkMedium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
