import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/core/utils/endpoints.dart';
import 'package:malaeb/features/profile/data/data_source/remote/api_profile_remote_data_source.dart';
import 'package:malaeb/features/profile/data/models/profile_model.dart';

@LazySingleton(as: ApiProfileRemoteDataSource)
class ApiProfileRemoteDataSourceImpl implements ApiProfileRemoteDataSource {
  final ApiService _apiService;

  ApiProfileRemoteDataSourceImpl({required this._apiService});

  @override
  Future<ProfileModel> getProfile() async {
    final response = await _apiService.get(Endpoints.profileEndpoint);
    final responseData = ProfileModel.fromJson(response.data);
    return responseData;
  }
}
