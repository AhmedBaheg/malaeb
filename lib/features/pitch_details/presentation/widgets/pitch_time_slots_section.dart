import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/pitch_date_slot.dart';

/// Displays available and booked hourly time slots in a 2-column grid.
class PitchTimeSlotsSection extends StatelessWidget {
  const PitchTimeSlotsSection({
    super.key,
    required this.schedule,
    required this.selectedSlotIndex,
    required this.onSlotSelected,
  });

  final PitchDateSchedule schedule;
  final int selectedSlotIndex;
  final ValueChanged<int> onSlotSelected;

  Widget _buildSlotTile(AppLocalizations l10n, PitchTimeSlot slot, int index) {
    final isSelected = index == selectedSlotIndex && !slot.isBooked;
    final bgColor = slot.isBooked
        ? AppColors.bookedSlotFill
        : isSelected
        ? AppColors.primary
        : AppColors.inputFill;
    final textStyle = slot.isBooked
        ? AppTextStyles.slotTextBooked
        : isSelected
        ? AppTextStyles.slotTextLight
        : AppTextStyles.slotTextDark;
    final label = slot.isBooked
        ? l10n.pitchDetailsSlotBooked(slot.timeLabel)
        : l10n.pitchDetailsSlotFree(slot.timeLabel);

    return Expanded(
      child: InkWell(
        onTap: slot.isBooked ? null : () => onSlotSelected(index),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
        child: Container(
          constraints: BoxConstraints(
            minHeight: AppDimensions.timeSlotHeight.h,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceXs.w,
            vertical: AppDimensions.spaceSm.h,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
            border: slot.isBooked || isSelected
                ? null
                : Border.all(
                    color: AppColors.inputBorder,
                    width: AppDimensions.inputBorderWidth,
                  ),
          ),
          alignment: Alignment.center,
          child: Text(label, style: textStyle, textAlign: TextAlign.center),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slots = schedule.slots;
    final rows = <Widget>[];
    for (var i = 0; i < slots.length; i += 2) {
      rows.add(
        Row(
          children: [
            _buildSlotTile(l10n, slots[i], i),
            SizedBox(width: AppDimensions.spaceXs.w),
            if (i + 1 < slots.length)
              _buildSlotTile(l10n, slots[i + 1], i + 1)
            else
              const Expanded(child: SizedBox.shrink()),
          ],
        ),
      );
      if (i + 2 < slots.length) {
        rows.add(SizedBox(height: AppDimensions.spaceXs.h));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                l10n.pitchDetailsAvailableTimes,
                style: AppTextStyles.brandTitleDark,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: AppDimensions.spaceXs.w),
            Text(
              l10n.pitchDetailsFreeSlotsCount(schedule.freeSlotsCount),
              style: AppTextStyles.labelGreen,
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        ...rows,
      ],
    );
  }
}
