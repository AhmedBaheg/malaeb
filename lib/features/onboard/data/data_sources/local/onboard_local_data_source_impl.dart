import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/features/onboard/data/data_sources/local/onboard_local_data_source.dart';

/// Persistent local data source tracking whether onboarding was completed.
@LazySingleton(as: OnboardLocalDataSource)
class OnboardLocalDataSourceImpl implements OnboardLocalDataSource {
  final FlutterSecureStorage _storage;

  static const String _onboardCompletedKey = 'onboard_completed';

  const OnboardLocalDataSourceImpl({required this._storage});

  @override
  Future<void> saveOnboardCompleted() async {
    await _storage.write(key: _onboardCompletedKey, value: 'true');
  }

  @override
  Future<bool> isOnboardCompleted() async {
    final value = await _storage.read(key: _onboardCompletedKey);
    return value == 'true';
  }
}
