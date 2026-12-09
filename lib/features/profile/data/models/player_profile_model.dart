import '../../domain/entities/player_profile.dart';

/// Data model for [UpcomingBooking] supporting map serialization.
class UpcomingBookingModel {
  const UpcomingBookingModel({
    required this.id,
    required this.venueName,
    required this.scheduleLabel,
    required this.paymentBadge,
    required this.priceEgp,
  });

  final String id;
  final String venueName;
  final String scheduleLabel;
  final String paymentBadge;
  final int priceEgp;

  factory UpcomingBookingModel.fromMap(Map<String, dynamic> map) {
    return UpcomingBookingModel(
      id: map['id'] as String? ?? '',
      venueName: map['venueName'] as String? ?? '',
      scheduleLabel: map['scheduleLabel'] as String? ?? '',
      paymentBadge: map['paymentBadge'] as String? ?? '',
      priceEgp: (map['priceEgp'] as num?)?.toInt() ?? 0,
    );
  }

  UpcomingBooking toEntity() => UpcomingBooking(
    id: id,
    venueName: venueName,
    scheduleLabel: scheduleLabel,
    paymentBadge: paymentBadge,
    priceEgp: priceEgp,
  );
}

/// Data model for [PlayerProfile] supporting map serialization.
class PlayerProfileModel {
  const PlayerProfileModel({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    required this.roleAreaBadge,
    required this.matchesCount,
    required this.upcomingCount,
    required this.paymentMethodLabel,
    this.upcomingBooking,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
  final String roleAreaBadge;
  final int matchesCount;
  final int upcomingCount;
  final String paymentMethodLabel;
  final UpcomingBookingModel? upcomingBooking;

  factory PlayerProfileModel.fromMap(Map<String, dynamic> map) {
    final bookingRaw = map['upcomingBooking'];
    return PlayerProfileModel(
      id: map['id'] as String? ?? '',
      fullName: map['fullName'] as String? ?? '',
      phoneNumber: map['phoneNumber'] as String? ?? '',
      roleAreaBadge: map['roleAreaBadge'] as String? ?? '',
      matchesCount: (map['matchesCount'] as num?)?.toInt() ?? 0,
      upcomingCount: (map['upcomingCount'] as num?)?.toInt() ?? 0,
      paymentMethodLabel: map['paymentMethodLabel'] as String? ?? '',
      upcomingBooking: bookingRaw is Map<String, dynamic>
          ? UpcomingBookingModel.fromMap(bookingRaw)
          : null,
    );
  }

  PlayerProfile toEntity() => PlayerProfile(
    id: id,
    fullName: fullName,
    phoneNumber: phoneNumber,
    roleAreaBadge: roleAreaBadge,
    matchesCount: matchesCount,
    upcomingCount: upcomingCount,
    paymentMethodLabel: paymentMethodLabel,
    upcomingBooking: upcomingBooking?.toEntity(),
  );
}
