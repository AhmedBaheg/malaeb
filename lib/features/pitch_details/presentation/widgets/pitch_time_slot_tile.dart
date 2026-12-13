import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_slot_entity.dart';

class PitchTimeSlotTile extends StatelessWidget {
  const PitchTimeSlotTile({
    super.key,
    required this.slot,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  });

  final PitchSlotEntity slot;
  final int index;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final isBooked = slot.status.toLowerCase() == 'booked';
    final isSelected = index == selectedIndex && !isBooked;
    final backgroundColor = isBooked
        ? AppColors.bookedSlotFill
        : isSelected
            ? AppColors.primary
            : AppColors.inputFill;
    final textStyle = isBooked
        ? AppTextStyles.slotTextBooked
        : isSelected
            ? AppTextStyles.slotTextLight
            : AppTextStyles.slotTextDark;
    final label = isBooked
        ? AppLocalizations.of(context).pitchDetailsSlotBooked(slot.time)
        : AppLocalizations.of(context).pitchDetailsSlotFree(slot.time);

    return InkWell(
      onTap: isBooked ? null : () => onTap(index),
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
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
          border: isBooked || isSelected
              ? null
              : Border.all(
                  color: AppColors.inputBorder,
                  width: AppDimensions.inputBorderWidth,
                ),
        ),
        alignment: Alignment.center,
        child: Text(label, style: textStyle, textAlign: TextAlign.center),
      ),
    );
  }
}
