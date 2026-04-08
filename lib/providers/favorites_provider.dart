import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../core/constants/app_constants.dart';
import '../data/models/location.dart';
import '../data/repositories/location_repository.dart';
import 'location_provider.dart';

// ── Favorites IDs (persisted in Hive) ──────────────────────────────────────

class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier() : super(_loadFromHive());

  static Set<String> _loadFromHive() {
    final box = Hive.box<String>(AppConstants.favoritesBox);
    return box.values.toSet();
  }

  Box<String> get _box => Hive.box<String>(AppConstants.favoritesBox);

  bool isFavorite(String locationId) => state.contains(locationId);

  Future<void> toggle(String locationId) async {
    if (state.contains(locationId)) {
      await _box.delete(locationId);
      state = {...state}..remove(locationId);
    } else {
      await _box.put(locationId, locationId);
      state = {...state, locationId};
    }
  }

  Future<void> remove(String locationId) async {
    await _box.delete(locationId);
    state = {...state}..remove(locationId);
  }

  Future<void> clear() async {
    await _box.clear();
    state = {};
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  return FavoritesNotifier();
});

// ── Favorite Locations (full Location objects) ──────────────────────────────

final favoriteLocationsProvider =
    FutureProvider.autoDispose<List<Location>>((ref) async {
  final ids = ref.watch(favoritesProvider);
  if (ids.isEmpty) return [];

  final repo = ref.watch(locationRepositoryProvider);
  final results = await Future.wait(
    ids.map((id) => repo.getLocationById(id)),
  );
  return results.whereType<Location>().toList();
});
