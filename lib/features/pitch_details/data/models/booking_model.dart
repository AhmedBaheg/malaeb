
import 'package:malaeb/features/pitch_details/domain/entities/booking_entity.dart';

class BookingModel {
  final String bookingId;
  final String status;
  final String pitchName;
  final String date;
  final String slotTime;
  final double amountDue;
  final String currency;
  final String paymentMethod;
  final String note;

  const BookingModel({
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

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      bookingId: json['bookingId'] as String,
      status: json['status'] as String,
      pitchName: json['pitchName'] as String,
      date: json['date'] as String,
      slotTime: json['slotTime'] as String,
      amountDue: (json['amountDue'] as num).toDouble(),
      currency: json['currency'] as String,
      paymentMethod: json['paymentMethod'] as String,
      note: json['note'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'status': status,
      'pitchName': pitchName,
      'date': date,
      'slotTime': slotTime,
      'amountDue': amountDue,
      'currency': currency,
      'paymentMethod': paymentMethod,
      'note': note,
    };
  }

  BookingEntity toEntity() {
    return BookingEntity(
      bookingId: bookingId,
      status: status,
      pitchName: pitchName,
      date: date,
      slotTime: slotTime,
      amountDue: amountDue,
      currency: currency,
      paymentMethod: paymentMethod,
      note: note,
    );
  }

  factory BookingModel.fromEntity(BookingEntity entity) {
    return BookingModel(
      bookingId: entity.bookingId,
      status: entity.status,
      pitchName: entity.pitchName,
      date: entity.date,
      slotTime: entity.slotTime,
      amountDue: entity.amountDue,
      currency: entity.currency,
      paymentMethod: entity.paymentMethod,
      note: entity.note,
    );
  }
}

