import 'package:malaeb/features/profile/data/models/profile_model.dart';

abstract class ApiProfileRemoteDataSource {

  Future<ProfileModel> getProfile();

}
