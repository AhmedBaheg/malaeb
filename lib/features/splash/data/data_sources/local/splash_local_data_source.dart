import 'package:malaeb/features/splash/data/models/splash_session_model.dart';

/// Local data source contract for reading startup session state.
abstract class SplashLocalDataSource {
  Future<SplashSessionModel> getSplashSession();
}
