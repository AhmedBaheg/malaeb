import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/profile/domain/entities/profile_entity.dart';

abstract class ProfileRepo {

  Future<Result<ProfileEntity>> getProfile();

}
