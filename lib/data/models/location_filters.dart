import 'product_category.dart';

/// Active filter state — passed to the Supabase RPC and in-memory filter logic.
class LocationFilters {
  const LocationFilters({
    this.radiusKm = 25.0,
    this.categories = const [],
    this.hatRohmilch = false,
    this.hatWildfleisch = false,
    this.hatInnereien = false,
    this.hatColostrum = false,
    this.hatBlut = false,
    this.hatFisch = false,
    this.nurBio = false,
    this.nurDemeter = false,
    this.nurVerifiziert = false,
    this.nurJetztGeoeffnet = false,
  });

  final double radiusKm;
  final List<LocationCategory> categories;

  // Product flags
  final bool hatRohmilch;
  final bool hatWildfleisch;
  final bool hatInnereien;
  final bool hatColostrum;
  final bool hatBlut;
  final bool hatFisch;

  // Quality flags
  final bool nurBio;
  final bool nurDemeter;
  final bool nurVerifiziert;
  final bool nurJetztGeoeffnet;

  static const empty = LocationFilters();

  bool get hasActiveFilters {
    return categories.isNotEmpty ||
        hatRohmilch ||
        hatWildfleisch ||
        hatInnereien ||
        hatColostrum ||
        hatBlut ||
        hatFisch ||
        nurBio ||
        nurDemeter ||
        nurVerifiziert ||
        nurJetztGeoeffnet;
  }

  int get activeFilterCount {
    var count = categories.length;
    if (hatRohmilch) count++;
    if (hatWildfleisch) count++;
    if (hatInnereien) count++;
    if (hatColostrum) count++;
    if (hatBlut) count++;
    if (hatFisch) count++;
    if (nurBio) count++;
    if (nurDemeter) count++;
    if (nurVerifiziert) count++;
    if (nurJetztGeoeffnet) count++;
    return count;
  }

  LocationFilters copyWith({
    double? radiusKm,
    List<LocationCategory>? categories,
    bool? hatRohmilch,
    bool? hatWildfleisch,
    bool? hatInnereien,
    bool? hatColostrum,
    bool? hatBlut,
    bool? hatFisch,
    bool? nurBio,
    bool? nurDemeter,
    bool? nurVerifiziert,
    bool? nurJetztGeoeffnet,
  }) {
    return LocationFilters(
      radiusKm: radiusKm ?? this.radiusKm,
      categories: categories ?? this.categories,
      hatRohmilch: hatRohmilch ?? this.hatRohmilch,
      hatWildfleisch: hatWildfleisch ?? this.hatWildfleisch,
      hatInnereien: hatInnereien ?? this.hatInnereien,
      hatColostrum: hatColostrum ?? this.hatColostrum,
      hatBlut: hatBlut ?? this.hatBlut,
      hatFisch: hatFisch ?? this.hatFisch,
      nurBio: nurBio ?? this.nurBio,
      nurDemeter: nurDemeter ?? this.nurDemeter,
      nurVerifiziert: nurVerifiziert ?? this.nurVerifiziert,
      nurJetztGeoeffnet: nurJetztGeoeffnet ?? this.nurJetztGeoeffnet,
    );
  }

  /// Toggle a category in/out of the selected list.
  LocationFilters toggleCategory(LocationCategory category) {
    final updated = List<LocationCategory>.from(categories);
    if (updated.contains(category)) {
      updated.remove(category);
    } else {
      updated.add(category);
    }
    return copyWith(categories: updated);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationFilters &&
          radiusKm == other.radiusKm &&
          categories.toString() == other.categories.toString() &&
          hatRohmilch == other.hatRohmilch &&
          hatWildfleisch == other.hatWildfleisch &&
          hatInnereien == other.hatInnereien &&
          hatColostrum == other.hatColostrum &&
          hatBlut == other.hatBlut &&
          hatFisch == other.hatFisch &&
          nurBio == other.nurBio &&
          nurDemeter == other.nurDemeter &&
          nurVerifiziert == other.nurVerifiziert &&
          nurJetztGeoeffnet == other.nurJetztGeoeffnet;

  @override
  int get hashCode => Object.hash(
        radiusKm,
        categories,
        hatRohmilch,
        hatWildfleisch,
        hatInnereien,
        hatColostrum,
        hatBlut,
        hatFisch,
        nurBio,
        nurDemeter,
        nurVerifiziert,
        nurJetztGeoeffnet,
      );
}
