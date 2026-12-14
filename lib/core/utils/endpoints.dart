class Endpoints {
  static const String baseUrl =
      'https://malaeb-api.malaeb-api.workers.dev/api/v1';

  // Endpoints
  static const String registerEndpoint = '/auth/register';
  static const String loginEndpoint = '/auth/login';
  static const String logoutEndpoint = '/auth/logout';

  static const String offersEndpoint = '/offers';
  static const String pitchesEndpoint = '/pitches';
  static const String bookingsEndpoint = '/bookings';
  static const String profileEndpoint = '/profile';

  static String pitchDetailsEndpoint(String pitchId) =>
      '$pitchesEndpoint/$pitchId';

  static String resolveMediaUrl(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty ||
        trimmed.startsWith('http://') ||
        trimmed.startsWith('https://')) {
      return trimmed;
    }
    final origin = Uri.parse(baseUrl).origin;
    return trimmed.startsWith('/') ? '$origin$trimmed' : '$origin/$trimmed';
  }
}
