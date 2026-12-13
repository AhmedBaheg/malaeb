import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';

/// Data model for [SplashSession] supporting map serialization.
class SplashSessionModel {
  const SplashSessionModel({
    required this.hasCompletedOnboard,
    required this.isSignedIn,
  });

  final bool hasCompletedOnboard;
  final bool isSignedIn;

  factory SplashSessionModel.fromMap(Map<String, dynamic> map) {
    return SplashSessionModel(
      hasCompletedOnboard: map['hasCompletedOnboard'] as bool? ?? false,
      isSignedIn: map['isSignedIn'] as bool? ?? false,
    );
  }

  SplashSession toEntity() => SplashSession(
    hasCompletedOnboard: hasCompletedOnboard,
    isSignedIn: isSignedIn,
  );
}
