import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:malaeb/core/constants/app_dimensions.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_cash_payment_card.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_date_picker_section.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_photos_gallery.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_time_slots_section.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_title_location_section.dart';

class PitchDetailsScrollContent extends StatelessWidget {
  const PitchDetailsScrollContent({
    super.key,
    required this.pitch,
    required this.categoryLabel,
    required this.selectedPhotoIndex,
    required this.selectedDateIndex,
    required this.selectedSlotIndex,
    required this.selectedSchedule,
    required this.pricePerHour,
    required this.onPhotoSelected,
    required this.onDateSelected,
    required this.onSlotSelected,
  });

  final PitchEntity pitch;
  final String categoryLabel;
  final int selectedPhotoIndex;
  final int selectedDateIndex;
  final int selectedSlotIndex;
  final PitchScheduleEntity? selectedSchedule;
  final int pricePerHour;
  final ValueChanged<int> onPhotoSelected;
  final ValueChanged<int> onDateSelected;
  final ValueChanged<int> onSlotSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.screenHorizontalPadding.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PitchPhotosGallery(
            images: pitch.photos,
            selectedIndex: selectedPhotoIndex,
            badgeLabel: '$categoryLabel • ${pitch.size}',
            onPhotoSelected: onPhotoSelected,
          ),
          SizedBox(height: AppDimensions.spaceLg.h),
          PitchTitleLocationSection(
            name: pitch.name,
            pricePerHour: pricePerHour,
            fullAddress: pitch.address.isNotEmpty
                ? pitch.address
                : pitch.location.address,
          ),
          SizedBox(height: AppDimensions.spaceLg.h),
          PitchDatePickerSection(
            schedules: pitch.schedule,
            selectedIndex: selectedDateIndex,
            onDateSelected: onDateSelected,
          ),
          SizedBox(height: AppDimensions.spaceLg.h),
          PitchTimeSlotsSection(
            schedule: selectedSchedule,
            selectedSlotIndex: selectedSlotIndex,
            onSlotSelected: onSlotSelected,
          ),
          SizedBox(height: AppDimensions.spaceLg.h),
          PitchCashPaymentCard(pricePerHour: pricePerHour),
        ],
      ),
    );
  }
}
