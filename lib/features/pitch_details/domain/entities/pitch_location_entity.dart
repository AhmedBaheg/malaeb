class PitchLocationEntity {
  final String address;
  final double distanceKm;
  final double lat;
  final double lng;

  const PitchLocationEntity({
    required this.address,
    required this.distanceKm,
    required this.lat,
    required this.lng,
  });
}