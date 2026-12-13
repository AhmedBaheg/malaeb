import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/services/api_service.dart';
import 'package:malaeb/core/utils/endpoints.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  ApiService get apiService => ApiService(baseUrl: Endpoints.baseUrl);

  @Named('homeDelay')
  Duration get homeDelay => const Duration(seconds: 2);

  @Named('splashDelay')
  Duration get splashDelay => const Duration(seconds: 3);
}
