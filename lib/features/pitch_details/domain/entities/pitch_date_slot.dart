/// Represents a single hourly booking slot on a pitch schedule.
class PitchTimeSlot {
  const PitchTimeSlot({
    required this.id,
    required this.timeLabel,
    required this.isBooked,
  });

  final String id;
  final String timeLabel;
  final bool isBooked;
}

/// Represents a bookable day and its available/booked time slots.
class PitchDateSchedule {
  const PitchDateSchedule({
    required this.id,
    required this.dayLabel,
    required this.dateLabel,
    required this.slots,
  });

  final String id;
  final String dayLabel;
  final String dateLabel;
  final List<PitchTimeSlot> slots;

  int get freeSlotsCount => slots.where((slot) => !slot.isBooked).length;
}
