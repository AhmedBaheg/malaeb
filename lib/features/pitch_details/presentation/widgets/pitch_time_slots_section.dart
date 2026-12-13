import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_slot_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_time_slots_grid.dart';

class PitchTimeSlotsSection extends StatelessWidget {
  const PitchTimeSlotsSection({
    super.key,
    required this.schedule,
    required this.selectedSlotIndex,
    required this.onSlotSelected,
  });

  final PitchScheduleEntity? schedule;
  final int selectedSlotIndex;
  final ValueChanged<int> onSlotSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slots = schedule?.slots ?? const <PitchSlotEntity>[];
    final freeSlotsCount =
        slots.where((slot) => slot.status.toLowerCase() != 'booked').length;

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
              l10n.pitchDetailsFreeSlotsCount(freeSlotsCount),
              style: AppTextStyles.labelGreen,
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spaceSm.h),
        if (slots.isEmpty)
          _buildEmptyState(l10n)
        else
          PitchTimeSlotsGrid(
            slots: slots,
            selectedSlotIndex: selectedSlotIndex,
            onSlotSelected: onSlotSelected,
          ),
      ],
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.spaceMd.r),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm.r),
        border: Border.all(
          color: AppColors.inputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      child: Text(
        l10n.pitchDetailsNoSlots,
        style: AppTextStyles.bodyMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}
