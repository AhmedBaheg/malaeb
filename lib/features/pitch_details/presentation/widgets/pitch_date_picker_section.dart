import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_text_styles.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_date_option_card.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_schedule_empty_state.dart';

class PitchDatePickerSection extends StatelessWidget {
  const PitchDatePickerSection({
    super.key,
    required this.schedules,
    required this.selectedIndex,
    required this.onDateSelected,
  });

  final List<PitchScheduleEntity> schedules;
  final int selectedIndex;
  final ValueChanged<int> onDateSelected;

  Widget _buildDateCard(int index) {
    final schedule = schedules[index];
    return PitchDateOptionCard(
      day: schedule.day,
      date: schedule.date,
      isSelected: index == selectedIndex,
      onTap: () => onDateSelected(index),
    );
  }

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
        if (schedules.isEmpty)
          const PitchScheduleEmptyState()
        else if (schedules.length <= 4)
          Row(
            children: List.generate(schedules.length, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: index < schedules.length - 1
                        ? AppDimensions.spaceXs.w
                        : 0,
                  ),
                  child: _buildDateCard(index),
                ),
              );
            }),
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(schedules.length, (index) {
                return Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: index < schedules.length - 1
                        ? AppDimensions.spaceXs.w
                        : 0,
                  ),
                  child: SizedBox(
                    width: AppDimensions.dateOptionScrollWidth.w,
                    child: _buildDateCard(index),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }

}
