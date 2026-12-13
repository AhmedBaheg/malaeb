import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/home/domain/entities/category_pitches_entity.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';
import 'package:malaeb/features/home/domain/repo/home_repo.dart';

@lazySingleton
class GetPitchesUseCase {
  final HomeRepo _homeRepo;

  GetPitchesUseCase({required HomeRepo homeRepo})
      : _homeRepo = homeRepo;

  Future<Result<CategoryPitchesEntity>> call({
    required PitchCategory category,
  }) {
    return _homeRepo.getPitches(category: category);
  }
}
