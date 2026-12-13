import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/assets/app_assets.dart';
import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';

/// Card highlighting the cash-at-venue payment policy for the selected pitch.
class PitchCashPaymentCard extends StatelessWidget {
  const PitchCashPaymentCard({super.key, required this.pricePerHour});

  final int pricePerHour;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceMd.r),
      decoration: BoxDecoration(
        color: AppColors.paymentCardFill,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        border: Border.all(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: AppDimensions.cashBadgeSize.r,
                  height: AppDimensions.cashBadgeSize.r,
                  decoration: BoxDecoration(
                    color: AppColors.cashIconMint,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMd.r,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    AppAssets.cashPaymentIcon,
                    width: AppDimensions.inputIconSize.r,
                    height: AppDimensions.inputIconSize.r,
                  ),
                ),
                SizedBox(width: AppDimensions.spaceSm.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.pitchDetailsPaymentTitle,
                        style: AppTextStyles.cardTitle,
                      ),
                      Text(
                        l10n.pitchDetailsPaymentSubtitle(pricePerHour),
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.spaceXs.w),
          Image.asset(
            AppAssets.checkCircleIcon,
            width: AppDimensions.inputIconSize.r,
            height: AppDimensions.inputIconSize.r,
          ),
        ],
      ),
    );
  }
}
