import '../../domain/entities/upcoming_booking_entity.dart';

class UpcomingBookingModel {
  final String bookingId;
  final String pitchName;
  final String date;
  final String slotTime;
  final double amountDue;
  final String currency;
  final String paymentMethod;

  const UpcomingBookingModel({
    required this.bookingId,
    required this.pitchName,
    required this.date,
    required this.slotTime,
    required this.amountDue,
    required this.currency,
    required this.paymentMethod,
  });

  factory UpcomingBookingModel.fromJson(Map<String, dynamic> json) {
    return UpcomingBookingModel(
      bookingId: json['bookingId'] as String,
      pitchName: json['pitchName'] as String,
      date: json['date'] as String,
      slotTime: json['slotTime'] as String,
      amountDue: (json['amountDue'] as num).toDouble(),
      currency: json['currency'] as String,
      paymentMethod: json['paymentMethod'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'pitchName': pitchName,
      'date': date,
      'slotTime': slotTime,
      'amountDue': amountDue,
      'currency': currency,
      'paymentMethod': paymentMethod,
    };
  }

  UpcomingBookingEntity toEntity() {
    return UpcomingBookingEntity(
      bookingId: bookingId,
      pitchName: pitchName,
      date: date,
      slotTime: slotTime,
      amountDue: amountDue,
      currency: currency,
      paymentMethod: paymentMethod,
    );
  }
}
