enum PitchCategory {
  outdoor,
  indoor;

  static PitchCategory fromJson(String? value) {
    return PitchCategory.values.firstWhere(
      (category) => category.name == value,
      orElse: () => PitchCategory.outdoor,
    );
  }
}
