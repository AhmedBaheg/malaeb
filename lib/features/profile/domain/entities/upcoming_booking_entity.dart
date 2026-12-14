class UpcomingBookingEntity {
  final String bookingId;
  final String pitchName;
  final String date;
  final String slotTime;
  final double amountDue;
  final String currency;
  final String paymentMethod;

  const UpcomingBookingEntity({
    required this.bookingId,
    required this.pitchName,
    required this.date,
    required this.slotTime,
    required this.amountDue,
    required this.currency,
    required this.paymentMethod,
  });
}
