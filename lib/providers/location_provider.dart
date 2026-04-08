import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../data/models/location.dart';
import '../data/repositories/location_repository.dart';
import 'filter_provider.dart';
import 'manual_location_provider.dart';

// ── Repo ────────────────────────────────────────────────────────────────────
final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepository(useMockData: true); // flip to false with Supabase
});

// ── User Position ───────────────────────────────────────────────────────────

/// Fetches the user's current GPS position once.
/// Caches the result so downstream providers don't re-fetch on every rebuild.
final userPositionProvider = FutureProvider<LatLng?>((ref) async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) return null;

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return null;
  }

  if (permission == LocationPermission.deniedForever) return null;

  final position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  return LatLng(position.latitude, position.longitude);
});

// ── Nearby Locations ────────────────────────────────────────────────────────

/// The primary list of locations shown in Discover + Map tab.
/// Priority: manual selection → GPS → fallback (Munich)
final nearbyLocationsProvider =
    FutureProvider.autoDispose<List<Location>>((ref) async {
  final repo = ref.watch(locationRepositoryProvider);
  final filters = ref.watch(filterProvider);
  final manual = ref.watch(manualLocationProvider);
  final posAsync = ref.watch(userPositionProvider);

  final center = manual?.coordinates ??
      posAsync.valueOrNull ??
      const LatLng(48.1351, 11.5820);

  return repo.getNearbyLocations(center: center, filters: filters);
});

// ── Location Detail ─────────────────────────────────────────────────────────

final locationDetailProvider =
    FutureProvider.autoDispose.family<Location?, String>((ref, id) async {
  final repo = ref.watch(locationRepositoryProvider);
  return repo.getLocationById(id);
});

// ── Search Results ──────────────────────────────────────────────────────────

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider =
    FutureProvider.autoDispose<List<Location>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  if (query.trim().isEmpty) return [];

  final repo = ref.watch(locationRepositoryProvider);
  return repo.searchLocations(query.trim());
});
