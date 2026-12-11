import '../../models/splash_session_model.dart';

/// Remote data source contract reserved for startup config/session validation.
abstract interface class SplashRemoteDataSource {
  Future<SplashSessionModel> getSplashSession();
}
