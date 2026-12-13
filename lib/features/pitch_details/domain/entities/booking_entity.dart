class BookingEntity {
  final String bookingId;
  final String status;
  final String pitchName;
  final String date;
  final String slotTime;
  final double amountDue;
  final String currency;
  final String paymentMethod;
  final String note;

  const BookingEntity({
    required this.bookingId,
    required this.status,
    required this.pitchName,
    required this.date,
    required this.slotTime,
    required this.amountDue,
    required this.currency,
    required this.paymentMethod,
    required this.note,
  });
}
