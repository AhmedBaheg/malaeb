import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/routing/routes.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_booking_bottom_bar.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_header.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_scroll_content.dart';

class PitchDetailsContentLayout extends StatelessWidget {
  const PitchDetailsContentLayout({
    super.key,
    required this.pitch,
    required this.categoryLabel,
    required this.selectedPhotoIndex,
    required this.selectedDateIndex,
    required this.selectedSlotIndex,
    required this.selectedSchedule,
    required this.selectedDateTimeLabel,
    required this.pricePerHour,
    required this.paymentMethod,
    required this.isBooking,
    required this.onPhotoSelected,
    required this.onDateSelected,
    required this.onSlotSelected,
    required this.onBookTap,
  });

  final PitchEntity pitch;
  final String categoryLabel;
  final int selectedPhotoIndex;
  final int selectedDateIndex;
  final int selectedSlotIndex;
  final PitchScheduleEntity? selectedSchedule;
  final String selectedDateTimeLabel;
  final int pricePerHour;
  final String paymentMethod;
  final bool isBooking;
  final ValueChanged<int> onPhotoSelected;
  final ValueChanged<int> onDateSelected;
  final ValueChanged<int> onSlotSelected;
  final VoidCallback? onBookTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            PitchDetailsHeader(
              title: AppLocalizations.of(context).pitchDetailsTitle,
              onBackTap: () => context.pop(),
              onChatTap: () => context.push(AppRoutes.chat),
            ),
            Expanded(
              child: PitchDetailsScrollContent(
                pitch: pitch,
                categoryLabel: categoryLabel,
                selectedPhotoIndex: selectedPhotoIndex,
                selectedDateIndex: selectedDateIndex,
                selectedSlotIndex: selectedSlotIndex,
                selectedSchedule: selectedSchedule,
                pricePerHour: pricePerHour,
                onPhotoSelected: onPhotoSelected,
                onDateSelected: onDateSelected,
                onSlotSelected: onSlotSelected,
              ),
            ),
            PitchBookingBottomBar(
              selectedDateTimeLabel: selectedDateTimeLabel,
              pricePerHour: pricePerHour,
              paymentMethod: paymentMethod,
              isBooking: isBooking,
              onBookTap: onBookTap,
            ),
          ],
        ),
      ),
    );
  }
}
