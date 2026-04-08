import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/location_filters.dart';
import '../data/models/product_category.dart';

/// Global filter state — survives tab changes but resets on app restart.
class FilterNotifier extends StateNotifier<LocationFilters> {
  FilterNotifier() : super(LocationFilters.empty);

  void setRadius(double km) => state = state.copyWith(radiusKm: km);

  void toggleCategory(LocationCategory cat) =>
      state = state.toggleCategory(cat);

  void setRohmilch(bool v) => state = state.copyWith(hatRohmilch: v);
  void setWildfleisch(bool v) => state = state.copyWith(hatWildfleisch: v);
  void setInnereien(bool v) => state = state.copyWith(hatInnereien: v);
  void setColostrum(bool v) => state = state.copyWith(hatColostrum: v);
  void setBlut(bool v) => state = state.copyWith(hatBlut: v);
  void setFisch(bool v) => state = state.copyWith(hatFisch: v);

  void setNurBio(bool v) => state = state.copyWith(nurBio: v);
  void setNurDemeter(bool v) => state = state.copyWith(nurDemeter: v);
  void setNurVerifiziert(bool v) => state = state.copyWith(nurVerifiziert: v);
  void setNurJetztGeoeffnet(bool v) =>
      state = state.copyWith(nurJetztGeoeffnet: v);

  void reset() => state = LocationFilters.empty;
}

final filterProvider =
    StateNotifierProvider<FilterNotifier, LocationFilters>((ref) {
  return FilterNotifier();
});
