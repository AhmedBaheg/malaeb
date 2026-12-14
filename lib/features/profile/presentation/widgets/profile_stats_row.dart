import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Three-column horizontal summary row. Values are supplied by the host UI.
class ProfileStatsRow extends StatelessWidget {
  const ProfileStatsRow({
    super.key,
    required this.matchesCount,
    required this.upcomingCount,
    required this.paymentMethodLabel,
  });

  final String matchesCount;
  final String upcomingCount;
  final String paymentMethodLabel;

  Widget _statCard({
    required String value,
    required String label,
    required Color valueColor,
  }) {
    return Expanded(
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.profileStatCardMinHeight.h,
        ),
        padding: EdgeInsets.all(AppDimensions.spaceSm.r),
        decoration: BoxDecoration(
          color: AppColors.paymentCardFill,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: AppTextStyles.headingLarge.copyWith(color: valueColor),
              ),
            ),
            SizedBox(height: AppDimensions.spaceXxs.h),
            Text(
              label,
              style: AppTextStyles.labelMuted,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _statCard(
            value: matchesCount,
            label: l10n.profileMatchesLabel,
            valueColor: AppColors.primary,
          ),
          SizedBox(width: AppDimensions.spaceSm.w),
          _statCard(
            value: upcomingCount,
            label: l10n.profileUpcomingLabel,
            valueColor: AppColors.badgeGreen,
          ),
          SizedBox(width: AppDimensions.spaceSm.w),
          _statCard(
            value: paymentMethodLabel,
            label: l10n.profilePaymentLabel,
            valueColor: AppColors.textDark,
          ),
        ],
      ),
    );
  }
}
