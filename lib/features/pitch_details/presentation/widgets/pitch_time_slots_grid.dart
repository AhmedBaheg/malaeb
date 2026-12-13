import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_slot_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_time_slot_tile.dart';

class PitchTimeSlotsGrid extends StatelessWidget {
  const PitchTimeSlotsGrid({
    super.key,
    required this.slots,
    required this.selectedSlotIndex,
    required this.onSlotSelected,
  });

  final List<PitchSlotEntity> slots;
  final int selectedSlotIndex;
  final ValueChanged<int> onSlotSelected;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];

    for (var index = 0; index < slots.length; index += 2) {
      rows.add(
        Row(
          children: [
            Expanded(
              child: PitchTimeSlotTile(
                slot: slots[index],
                index: index,
                selectedIndex: selectedSlotIndex,
                onTap: onSlotSelected,
              ),
            ),
            SizedBox(width: AppDimensions.spaceXs.w),
            if (index + 1 < slots.length)
              Expanded(
                child: PitchTimeSlotTile(
                  slot: slots[index + 1],
                  index: index + 1,
                  selectedIndex: selectedSlotIndex,
                  onTap: onSlotSelected,
                ),
              )
            else
              const Expanded(child: SizedBox.shrink()),
          ],
        ),
      );
      if (index + 2 < slots.length) {
        rows.add(SizedBox(height: AppDimensions.spaceXs.h));
      }
    }

    return Column(children: rows);
  }
}
