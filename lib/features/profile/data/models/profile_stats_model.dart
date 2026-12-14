import '../../domain/entities/profile_stats_entity.dart';

class ProfileStatsModel {
  final int matchesPlayed;
  final int upcomingBookings;
  final String preferredPayment;

  const ProfileStatsModel({
    required this.matchesPlayed,
    required this.upcomingBookings,
    required this.preferredPayment,
  });

  factory ProfileStatsModel.fromJson(Map<String, dynamic> json) {
    return ProfileStatsModel(
      matchesPlayed: json['matchesPlayed'] as int,
      upcomingBookings: json['upcomingBookings'] as int,
      preferredPayment: json['preferredPayment'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'matchesPlayed': matchesPlayed,
      'upcomingBookings': upcomingBookings,
      'preferredPayment': preferredPayment,
    };
  }

  ProfileStatsEntity toEntity() {
    return ProfileStatsEntity(
      matchesPlayed: matchesPlayed,
      upcomingBookings: upcomingBookings,
      preferredPayment: preferredPayment,
    );
  }
}
