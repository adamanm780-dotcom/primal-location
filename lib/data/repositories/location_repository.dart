import 'package:latlong2/latlong.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../mock/mock_locations.dart';
import '../models/location.dart';
import '../models/location_filters.dart';
import '../models/product_category.dart';

/// Abstraction over the Supabase location data layer.
/// In development mode (useMockData = true) returns mock data without
/// needing a live Supabase connection.
class LocationRepository {
  LocationRepository({
    SupabaseClient? client,
    this.useMockData = true,
  }) : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  final bool useMockData;

  // ── Nearby locations ────────────────────────────────────────────────────────

  Future<List<Location>> getNearbyLocations({
    required LatLng center,
    required LocationFilters filters,
  }) async {
    if (useMockData) return _applyFilters(mockLocations, filters, center: center);

    try {
      final result = await _client.rpc(
        'get_nearby_locations',
        params: {
          'user_lat': center.latitude,
          'user_lng': center.longitude,
          'radius_km': filters.radiusKm,
          'filter_rohmilch': filters.hatRohmilch,
          'filter_wildfleisch': filters.hatWildfleisch,
          'filter_innereien': filters.hatInnereien,
          'filter_colostrum': filters.hatColostrum,
          'filter_blut': filters.hatBlut,
          'filter_fisch': filters.hatFisch,
          'filter_bio': filters.nurBio,
          'filter_demeter': filters.nurDemeter,
          'filter_verified': filters.nurVerifiziert,
          'filter_categories': filters.categories.isEmpty
              ? null
              : filters.categories.map((c) => c.name).toList(),
        },
      ) as List<dynamic>;

      return result
          .map((json) => Location.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw LocationRepositoryException('Datenbankfehler: ${e.message}');
    } catch (e) {
      throw LocationRepositoryException('Unbekannter Fehler: $e');
    }
  }

  // ── Location detail ─────────────────────────────────────────────────────────

  Future<Location?> getLocationById(String id) async {
    if (useMockData) {
      try {
        return mockLocations.firstWhere((l) => l.id == id);
      } catch (_) {
        return null;
      }
    }

    try {
      final result = await _client
          .from('locations')
          .select('''
            *,
            opening_hours(*),
            media_assets(url, is_primary)
          ''')
          .eq('id', id)
          .eq('is_active', true)
          .single();
      return Location.fromJson(result);
    } on PostgrestException catch (e) {
      if (e.code == 'PGRST116') return null; // no rows
      throw LocationRepositoryException(e.message);
    }
  }

  // ── Search ──────────────────────────────────────────────────────────────────

  Future<List<Location>> searchLocations(String query) async {
    if (useMockData) {
      final q = query.toLowerCase();
      return mockLocations.where((l) {
        return l.name.toLowerCase().contains(q) ||
            (l.shortDescription?.toLowerCase().contains(q) ?? false) ||
            l.address.toLowerCase().contains(q) ||
            l.tags.any((t) => t.toLowerCase().contains(q)) ||
            l.products.any((p) => p.label.toLowerCase().contains(q)) ||
            l.category.label.toLowerCase().contains(q) ||
            l.country.toLowerCase().contains(q);
      }).toList();
    }

    try {
      final result = await _client.rpc(
        'search_locations',
        params: {'search_query': query},
      ) as List<dynamic>;

      return result
          .map((json) => Location.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw LocationRepositoryException(e.message);
    }
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  static const _distance = Distance();

  List<Location> _applyFilters(
    List<Location> all,
    LocationFilters f, {
    LatLng? center,
  }) {
    var filtered = all.where((l) {
      if (f.categories.isNotEmpty && !f.categories.contains(l.category)) {
        return false;
      }
      if (f.hatRohmilch && !l.hatRohmilch) return false;
      if (f.hatWildfleisch && !l.hatWildfleisch) return false;
      if (f.hatInnereien && !l.hatInnereien) return false;
      if (f.hatColostrum && !l.hatColostrum) return false;
      if (f.hatBlut && !l.hatBlut) return false;
      if (f.hatFisch && !l.hatFisch) return false;
      if (f.nurBio && !l.isBio) return false;
      if (f.nurDemeter && !l.isDemeter) return false;
      if (f.nurVerifiziert && !l.isVerified) return false;
      if (f.nurJetztGeoeffnet && l.isOpen != true) return false;
      return true;
    });

    // Compute distances + apply radius filter
    if (center != null) {
      var withDistance = filtered.map((l) {
        final meters = _distance.as(
          LengthUnit.Meter,
          center,
          l.coordinates,
        );
        return l.copyWith(distanceMeters: meters);
      }).toList();

      // Filter by radius
      final radiusMeters = f.radiusKm * 1000;
      withDistance.removeWhere(
        (l) => (l.distanceMeters ?? 0) > radiusMeters,
      );

      // Sort by distance
      withDistance.sort((a, b) =>
          (a.distanceMeters ?? 0).compareTo(b.distanceMeters ?? 0));

      return withDistance;
    }

    return filtered.toList();
  }
}

class LocationRepositoryException implements Exception {
  LocationRepositoryException(this.message);
  final String message;
  @override
  String toString() => 'LocationRepositoryException: $message';
}
