import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pitch_date_slot.dart';

/// Horizontal row of selectable day and date cards.
class PitchDatePickerSection extends StatelessWidget {
  const PitchDatePickerSection({
    super.key,
    required this.schedules,
    required this.selectedIndex,
    required this.onDateSelected,
  });

  final List<PitchDateSchedule> schedules;
  final int selectedIndex;
  final ValueChanged<int> onDateSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.pitchDetailsSelectDayDate,
          style: AppTextStyles.brandTitleDark,
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        Row(
          children: List.generate(schedules.length, (index) {
            final item = schedules[index];
            final isSelected = index == selectedIndex;
            return Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index < schedules.length - 1
                      ? AppDimensions.spaceXs.w
                      : 0,
                ),
                child: InkWell(
                  onTap: () => onDateSelected(index),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
                  child: Container(
                    constraints: BoxConstraints(
                      minHeight: AppDimensions.dateOptionHeight.h,
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: AppDimensions.spaceSm.h,
                      horizontal: AppDimensions.spaceXxs.w,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.inputFill,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusSm.r,
                      ),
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
                          item.dayLabel,
                          style: isSelected
                              ? AppTextStyles.labelBadge
                              : AppTextStyles.labelMuted,
                        ),
                        Text(
                          item.dateLabel,
                          style: isSelected
                              ? AppTextStyles.cardTitleLight
                              : AppTextStyles.cardTitle,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
