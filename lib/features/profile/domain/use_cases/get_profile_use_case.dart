import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/profile/domain/entities/profile_entity.dart';
import 'package:malaeb/features/profile/domain/repo/profile_repo.dart';

@lazySingleton
class GetProfileUseCase {
  final ProfileRepo _profileRepo;

  GetProfileUseCase({required this._profileRepo});

  Future<Result<ProfileEntity>> getProfile() async {
    return await _profileRepo.getProfile();
  }
}
