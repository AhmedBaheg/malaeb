import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/features/auth/data/data_sources/local/auth_local_data_source.dart';

import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  getIt.init();

  final token = await getIt<AuthLocalDataSource>().getToken();

  getIt<ApiService>().updateToken(token);
}
