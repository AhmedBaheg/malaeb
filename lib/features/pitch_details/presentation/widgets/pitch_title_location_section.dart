import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Displays pitch uppercase title, hourly price, and full street address.
class PitchTitleLocationSection extends StatelessWidget {
  const PitchTitleLocationSection({
    super.key,
    required this.name,
    required this.pricePerHour,
    required this.fullAddress,
  });

  final String name;
  final int pricePerHour;
  final String fullAddress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                name.toUpperCase(),
                style: AppTextStyles.headingLarge,
              ),
            ),
            SizedBox(width: AppDimensions.spaceXs.w),
            Padding(
              padding: EdgeInsets.only(top: AppDimensions.spaceXxs.h),
              child: Text(
                l10n.homePricePerHour(pricePerHour),
                style: AppTextStyles.cardPrice,
              ),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spaceXs.h),
        Row(
          children: [
            SvgPicture.asset(
              AppAssets.locationIcon,
              width: AppDimensions.buttonIconSize.r,
              height: AppDimensions.buttonIconSize.r,
            ),
            SizedBox(width: AppDimensions.spaceXxs.w),
            Expanded(
              child: Text(fullAddress, style: AppTextStyles.bodyMedium),
            ),
          ],
        ),
      ],
    );
  }
}
