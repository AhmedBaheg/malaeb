/// Domain entity representing a player's upcoming pitch reservation.
class UpcomingBooking {
  const UpcomingBooking({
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
}

/// Domain entity representing the signed-in player's profile and booking summary.
class PlayerProfile {
  const PlayerProfile({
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
  final UpcomingBooking? upcomingBooking;
}
