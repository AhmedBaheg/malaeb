import '../../domain/entities/category_pitches_entity.dart';
import '../../domain/entities/pitch_category.dart';
import 'pitch_model.dart';

class CategoryPitchesModel {
  final PitchCategory category;
  final int count;
  final List<PitchModel> pitches;

  const CategoryPitchesModel({
    required this.category,
    required this.count,
    required this.pitches,
  });

  factory CategoryPitchesModel.fromJson(Map<String, dynamic> json) {
    final pitchesJson = json['pitches'] as List? ?? [];

    return CategoryPitchesModel(
      category: PitchCategory.fromJson(json['category'] as String?),
      count: (json['count'] as num?)?.toInt() ?? 0,
      pitches: pitchesJson.map((pitch) {
        return PitchModel.fromJson(pitch as Map<String, dynamic>);
      }).toList(),
    );
  }

  factory CategoryPitchesModel.fromEntity(CategoryPitchesEntity entity) {
    return CategoryPitchesModel(
      category: entity.category,
      count: entity.count,
      pitches: entity.pitches.map(PitchModel.fromEntity).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category.name,
      'count': count,
      'pitches': pitches.map((pitch) => pitch.toJson()).toList(),
    };
  }

  CategoryPitchesEntity toEntity() {
    return CategoryPitchesEntity(
      category: category,
      count: count,
      pitches: pitches.map((pitch) => pitch.toEntity()).toList(),
    );
  }
}
