import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:malaeb/core/localization/generated/app_localizations.dart';
import 'package:malaeb/core/theme/app_colors.dart';
import 'package:malaeb/core/widgets/app_snack_bar.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_schedule_entity.dart';
import 'package:malaeb/features/pitch_details/domain/entities/pitch_slot_entity.dart';
import 'package:malaeb/features/pitch_details/presentation/manager/booking/book_pitch_bloc.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/booking_confirmation_dialog.dart';
import 'package:malaeb/features/pitch_details/presentation/widgets/pitch_details_content_layout.dart';

class PitchDetailsContent extends StatefulWidget {
  const PitchDetailsContent({super.key, required this.pitch});

  final PitchEntity pitch;

  @override
  State<PitchDetailsContent> createState() => _PitchDetailsContentState();
}

class _PitchDetailsContentState extends State<PitchDetailsContent> {
  int _selectedPhotoIndex = 0;
  int _selectedDateIndex = 0;
  int _selectedSlotIndex = 0;

  PitchScheduleEntity? get _selectedSchedule {
    final schedules = widget.pitch.schedule;
    if (_selectedDateIndex < 0 || _selectedDateIndex >= schedules.length) {
      return null;
    }
    return schedules[_selectedDateIndex];
  }

  PitchSlotEntity? get _selectedSlot {
    final slots = _selectedSchedule?.slots;
    if (slots == null ||
        _selectedSlotIndex < 0 ||
        _selectedSlotIndex >= slots.length) {
      return null;
    }
    return slots[_selectedSlotIndex];
  }

  bool _isBooked(PitchSlotEntity slot) =>
      slot.status.toLowerCase() == 'booked';

  int _firstAvailableSlotIndex(PitchScheduleEntity schedule) {
    final index = schedule.slots.indexWhere((slot) => !_isBooked(slot));
    return index >= 0 ? index : 0;
  }

  void _selectDate(int index) {
    if (index < 0 || index >= widget.pitch.schedule.length) return;
    setState(() {
      _selectedDateIndex = index;
      _selectedSlotIndex =
          _firstAvailableSlotIndex(widget.pitch.schedule[index]);
    });
  }

  void _selectSlot(int index) {
    final slots = _selectedSchedule?.slots;
    if (slots == null ||
        index < 0 ||
        index >= slots.length ||
        _isBooked(slots[index])) {
      return;
    }
    setState(() => _selectedSlotIndex = index);
  }

  void _selectPhoto(int index) {
    if (index < 0 || index >= widget.pitch.photos.length) return;
    setState(() => _selectedPhotoIndex = index);
  }

  String _formatSelectedDateTime(BuildContext context) {
    final schedule = _selectedSchedule;
    final slot = _selectedSlot;
    if (schedule == null || slot == null) return '';

    final date = DateTime.tryParse(schedule.date);
    final dateLabel = date == null
        ? schedule.date
        : MaterialLocalizations.of(context).formatShortMonthDay(date);

    return '${schedule.day}, $dateLabel • ${slot.time}';
  }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pitch = widget.pitch;
    final pricePerHour = pitch.pricePerHour.round();
    final categoryLabel = pitch.category.toLowerCase() == 'outdoor'
        ? l10n.homeOutdoorTag
        : l10n.homeIndoorTag;

    return BlocConsumer<BookPitchBloc, BookPitchState>(
      listenWhen: (previous, current) =>
          current is BookPitchSuccessState || current is BookPitchFailureState,
      listener: (context, state) {
        if (state is BookPitchSuccessState) {
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            barrierColor: AppColors.dialogBarrier,
            builder: (_) => BookingConfirmationDialog(
              booking: state.bookingEntity,
            ),
          );
          return;
        }
        if (state is BookPitchFailureState) {
          AppSnackBar.showError(context, state.errorMessage);
        }
      },
      builder: (context, bookState) {
        final isBooking = bookState is BookPitchLoadingState;
        final slot = _selectedSlot;
        final schedule = _selectedSchedule;
        final canBook = !isBooking && slot != null && !_isBooked(slot);

        return PitchDetailsContentLayout(
          pitch: pitch,
          categoryLabel: categoryLabel,
          selectedPhotoIndex: _selectedPhotoIndex,
          selectedDateIndex: _selectedDateIndex,
          selectedSlotIndex: _selectedSlotIndex,
          selectedSchedule: schedule,
          selectedDateTimeLabel: _formatSelectedDateTime(context),
          pricePerHour: pricePerHour,
          paymentMethod: _capitalize(pitch.paymentMethod),
          isBooking: isBooking,
          onPhotoSelected: _selectPhoto,
          onDateSelected: _selectDate,
          onSlotSelected: _selectSlot,
          onBookTap: canBook
              ? () => context.read<BookPitchBloc>().add(
                    BookingPitchEvent(
                      pitchId: pitch.id,
                      date: schedule!.date,
                      slotTime: slot.time,
                      paymentMethod: pitch.paymentMethod,
                    ),
                  )
              : null,
        );
      },
    );
  }
}
