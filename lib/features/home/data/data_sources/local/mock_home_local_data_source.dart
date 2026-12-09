import '../../../../../core/assets/app_assets.dart';
import '../../../domain/entities/pitch_category.dart';
import '../../models/home_data_model.dart';
import '../../models/hot_offer_model.dart';
import '../../models/pitch_model.dart';

/// Local data source contract for home screen deals and pitch listings.
abstract interface class HomeLocalDataSource {
  Future<HomeDataModel> getHomeData();
}

/// Mock local data source providing sample deals and pitches from the design.
class MockHomeLocalDataSource implements HomeLocalDataSource {
  const MockHomeLocalDataSource({this.delay = const Duration(seconds: 2)});

  final Duration delay;

  @override
  Future<HomeDataModel> getHomeData() async {
    await Future<void>.delayed(delay);
    return const HomeDataModel(
      cityLabel: 'Maadi, Cairo',
      dealsCount: 2,
      featuredOffer: HotOfferModel(
        id: 'offer_1',
        badgeTag: 'NIGHT KICKOFF DEAL',
        title: '20% Off Night Slots',
        subtitle: 'Valid on all Maadi & Nasr City pitches',
        discountLabel: '-20%',
        paymentNote: 'Pay cash at venue',
      ),
      pitches: [
        PitchModel(
          id: 'pitch_1',
          name: 'Maadi Turf Arena',
          locationAndDistance: 'Degla, Maadi • 2.4 km',
          pricePerHour: 450,
          nextSlot: 'Tue, Dec 8 • 7:00 PM',
          paymentMethod: 'Cash',
          category: PitchCategory.outdoor,
          sizeLabel: '5v5',
          imageAssetPath: AppAssets.pitchOutdoor1,
        ),
        PitchModel(
          id: 'pitch_2',
          name: 'Zamalek Youth Stadium',
          locationAndDistance: 'Gezira Island • 5.1 km',
          pricePerHour: 600,
          nextSlot: 'Wed, Dec 9 • 9:00 PM',
          paymentMethod: 'Cash',
          category: PitchCategory.outdoor,
          sizeLabel: '7v7',
          imageAssetPath: AppAssets.pitchOutdoor2,
        ),
        PitchModel(
          id: 'pitch_3',
          name: 'Nasr City Dome Arena',
          locationAndDistance: 'Nasr City • 6.8 km',
          pricePerHour: 520,
          nextSlot: 'Tue, Dec 8 • 8:30 PM',
          paymentMethod: 'Cash',
          category: PitchCategory.indoor,
          sizeLabel: '5v5',
          imageAssetPath: AppAssets.pitchOutdoor1,
        ),
        PitchModel(
          id: 'pitch_4',
          name: 'New Cairo Futsal Hub',
          locationAndDistance: 'Fifth Settlement • 9.2 km',
          pricePerHour: 650,
          nextSlot: 'Wed, Dec 9 • 10:00 PM',
          paymentMethod: 'Cash',
          category: PitchCategory.indoor,
          sizeLabel: '6v6',
          imageAssetPath: AppAssets.pitchOutdoor2,
        ),
      ],
    );
  }
}
