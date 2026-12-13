import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';

class PitchDateOptionCard extends StatelessWidget {
  const PitchDateOptionCard({
    super.key,
    required this.day,
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  final String day;
  final String date;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final parsedDate = DateTime.tryParse(date);
    final dateLabel = parsedDate == null
        ? date
        : MaterialLocalizations.of(context).formatShortMonthDay(parsedDate);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.dateOptionHeight.h,
        ),
        padding: EdgeInsets.symmetric(
          vertical: AppDimensions.spaceSm.h,
          horizontal: AppDimensions.spaceXs.w,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.inputFill,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
          border: isSelected
              ? null
              : Border.all(
                  color: AppColors.inputBorder,
                  width: AppDimensions.inputBorderWidth,
                ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day,
              style: isSelected
                  ? AppTextStyles.labelBadge
                  : AppTextStyles.labelMuted,
            ),
            Text(
              dateLabel,
              style: isSelected
                  ? AppTextStyles.cardTitleLight
                  : AppTextStyles.cardTitle,
            ),
          ],
        ),
      ),
    );
  }
}
