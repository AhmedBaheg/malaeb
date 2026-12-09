import '../../models/player_profile_model.dart';

/// Local data source contract for player profile data.
abstract interface class ProfileLocalDataSource {
  Future<PlayerProfileModel> getPlayerProfile();
}

/// Mock local data source seeded with Omar El-Sayed's profile from Figma JSON.
class MockProfileLocalDataSource implements ProfileLocalDataSource {
  const MockProfileLocalDataSource();

  @override
  Future<PlayerProfileModel> getPlayerProfile() async {
    return const PlayerProfileModel(
      id: 'player_omar_1',
      fullName: 'Ahmed Baheg',
      phoneNumber: '01015774093',
      roleAreaBadge: 'Midfielder • Maadi',
      matchesCount: 12,
      upcomingCount: 1,
      paymentMethodLabel: 'CASH',
      upcomingBooking: UpcomingBookingModel(
        id: 'booking_1',
        venueName: 'Maadi Turf Arena',
        scheduleLabel: 'Tue, Dec 8 • 7:00 PM – 8:00 PM',
        paymentBadge: 'Cash',
        priceEgp: 450,
      ),
    );
  }
}
