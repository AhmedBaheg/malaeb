import '../../domain/entities/profile_entity.dart';
import 'profile_user_model.dart';
import 'profile_stats_model.dart';
import 'upcoming_booking_model.dart';

class ProfileModel {
  final ProfileUserModel user;
  final ProfileStatsModel stats;
  final List<UpcomingBookingModel> upcomingBookings;

  const ProfileModel({
    required this.user,
    required this.stats,
    required this.upcomingBookings,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      user: ProfileUserModel.fromJson(json['user']),
      stats: ProfileStatsModel.fromJson(json['stats']),
      upcomingBookings: (json['upcomingBookings'] as List)
          .map((item) => UpcomingBookingModel.fromJson(item))
          .toList(),
    );
  }

  ProfileEntity toEntity() {
    return ProfileEntity(
      user: user.toEntity(),
      stats: stats.toEntity(),
      upcomingBookings:
      upcomingBookings.map((item) => item.toEntity()).toList(),
    );
  }
}
