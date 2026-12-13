import 'pitch_category.dart';
import 'pitch_entity.dart';

class CategoryPitchesEntity {
  final PitchCategory category;
  final int count;
  final List<PitchEntity> pitches;

  const CategoryPitchesEntity({
    required this.category,
    required this.count,
    required this.pitches,
  });
}
