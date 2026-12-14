import 'profile_user_entity.dart';
import 'profile_stats_entity.dart';
import 'upcoming_booking_entity.dart';

class ProfileEntity {
  final ProfileUserEntity user;
  final ProfileStatsEntity stats;
  final List<UpcomingBookingEntity> upcomingBookings;

  const ProfileEntity({
    required this.user,
    required this.stats,
    required this.upcomingBookings,
  });
}
