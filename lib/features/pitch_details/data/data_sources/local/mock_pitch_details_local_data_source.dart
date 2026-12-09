import '../../../../../core/assets/app_assets.dart';
import '../../models/pitch_details_model.dart';

/// Local data source contract for pitch details.
abstract interface class PitchDetailsLocalDataSource {
  Future<PitchDetailsModel> getPitchDetails({required String pitchId});
}

/// Mock local data source providing sample pitch details with a 2-second delay.
class MockPitchDetailsLocalDataSource implements PitchDetailsLocalDataSource {
  const MockPitchDetailsLocalDataSource({
    this.delay = const Duration(seconds: 2),
  });

  final Duration delay;

  static const List<PitchDateScheduleModel> _defaultSchedules = [
    PitchDateScheduleModel(
      id: 'day_1',
      dayLabel: 'Tue',
      dateLabel: 'Dec 8',
      slots: [
        PitchTimeSlotModel(id: 's1', timeLabel: '6:00 PM', isBooked: true),
        PitchTimeSlotModel(id: 's2', timeLabel: '7:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's3', timeLabel: '8:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's4', timeLabel: '9:00 PM', isBooked: false),
      ],
    ),
    PitchDateScheduleModel(
      id: 'day_2',
      dayLabel: 'Wed',
      dateLabel: 'Dec 9',
      slots: [
        PitchTimeSlotModel(id: 's5', timeLabel: '6:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's6', timeLabel: '7:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's7', timeLabel: '8:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's8', timeLabel: '9:00 PM', isBooked: false),
      ],
    ),
    PitchDateScheduleModel(
      id: 'day_3',
      dayLabel: 'Thu',
      dateLabel: 'Dec 10',
      slots: [
        PitchTimeSlotModel(id: 's9', timeLabel: '6:00 PM', isBooked: true),
        PitchTimeSlotModel(id: 's10', timeLabel: '7:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's11', timeLabel: '8:00 PM', isBooked: true),
        PitchTimeSlotModel(id: 's12', timeLabel: '9:00 PM', isBooked: false),
      ],
    ),
    PitchDateScheduleModel(
      id: 'day_4',
      dayLabel: 'Fri',
      dateLabel: 'Dec 11',
      slots: [
        PitchTimeSlotModel(id: 's13', timeLabel: '6:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's14', timeLabel: '7:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's15', timeLabel: '8:00 PM', isBooked: false),
        PitchTimeSlotModel(id: 's16', timeLabel: '9:00 PM', isBooked: true),
      ],
    ),
  ];

  static const Map<String, PitchDetailsModel> _mockPitches = {
    'pitch_1': PitchDetailsModel(
      id: 'pitch_1',
      name: 'Maadi Turf Arena',
      fullAddress: 'St. 216, Degla, Maadi, Cairo • 2.4 km away',
      pricePerHour: 450,
      paymentMethod: 'Cash',
      isOutdoor: true,
      sizeLabel: '5v5',
      galleryImages: [
        AppAssets.pitchOutdoor2,
        AppAssets.pitchOutdoor1,
        AppAssets.pitchOutdoor2,
      ],
      schedules: _defaultSchedules,
    ),
    'pitch_2': PitchDetailsModel(
      id: 'pitch_2',
      name: 'Zamalek Youth Stadium',
      fullAddress: 'Gezira Island, Zamalek, Cairo • 5.1 km away',
      pricePerHour: 600,
      paymentMethod: 'Cash',
      isOutdoor: true,
      sizeLabel: '7v7',
      galleryImages: [
        AppAssets.pitchOutdoor2,
        AppAssets.pitchOutdoor1,
        AppAssets.pitchOutdoor2,
      ],
      schedules: _defaultSchedules,
    ),
    'pitch_3': PitchDetailsModel(
      id: 'pitch_3',
      name: 'Nasr City Dome Arena',
      fullAddress: 'Abbas El-Akkad, Nasr City, Cairo • 6.8 km away',
      pricePerHour: 520,
      paymentMethod: 'Cash',
      isOutdoor: false,
      sizeLabel: '5v5',
      galleryImages: [
        AppAssets.pitchOutdoor1,
        AppAssets.pitchOutdoor2,
        AppAssets.pitchOutdoor1,
      ],
      schedules: _defaultSchedules,
    ),
    'pitch_4': PitchDetailsModel(
      id: 'pitch_4',
      name: 'New Cairo Futsal Hub',
      fullAddress: '90th Street, Fifth Settlement, Cairo • 9.2 km away',
      pricePerHour: 650,
      paymentMethod: 'Cash',
      isOutdoor: false,
      sizeLabel: '6v6',
      galleryImages: [
        AppAssets.pitchOutdoor2,
        AppAssets.pitchOutdoor1,
        AppAssets.pitchOutdoor2,
      ],
      schedules: _defaultSchedules,
    ),
  };

  @override
  Future<PitchDetailsModel> getPitchDetails({required String pitchId}) async {
    await Future<void>.delayed(delay);
    return _mockPitches[pitchId] ?? _mockPitches['pitch_1']!;
  }
}
