import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

/// Represents a manually chosen location with a display name.
class ManualLocation {
  const ManualLocation({
    required this.name,
    required this.coordinates,
  });
  final String name;
  final LatLng coordinates;
}

class ManualLocationNotifier extends StateNotifier<ManualLocation?> {
  ManualLocationNotifier() : super(null);

  void set(ManualLocation location) => state = location;
  void clear() => state = null;
}

final manualLocationProvider =
    StateNotifierProvider<ManualLocationNotifier, ManualLocation?>(
  (ref) => ManualLocationNotifier(),
);

/// Hardcoded coordinates for major DACH cities.
/// Used for instant manual selection without geocoding network calls.
const dachCities = [
  ManualLocation(name: 'München', coordinates: LatLng(48.1351, 11.5820)),
  ManualLocation(name: 'Wien', coordinates: LatLng(48.2083, 16.3731)),
  ManualLocation(name: 'Zürich', coordinates: LatLng(47.3769, 8.5417)),
  ManualLocation(name: 'Berlin', coordinates: LatLng(52.5200, 13.4050)),
  ManualLocation(name: 'Hamburg', coordinates: LatLng(53.5511, 9.9937)),
  ManualLocation(name: 'Köln', coordinates: LatLng(50.9333, 6.9500)),
  ManualLocation(name: 'Frankfurt', coordinates: LatLng(50.1109, 8.6821)),
  ManualLocation(name: 'Stuttgart', coordinates: LatLng(48.7758, 9.1829)),
  ManualLocation(name: 'Freiburg', coordinates: LatLng(47.9990, 7.8421)),
  ManualLocation(name: 'Salzburg', coordinates: LatLng(47.8095, 13.0550)),
  ManualLocation(name: 'Graz', coordinates: LatLng(47.0707, 15.4395)),
  ManualLocation(name: 'Innsbruck', coordinates: LatLng(47.2692, 11.4041)),
  ManualLocation(name: 'Linz', coordinates: LatLng(48.3069, 14.2858)),
  ManualLocation(name: 'Basel', coordinates: LatLng(47.5596, 7.5886)),
  ManualLocation(name: 'Bern', coordinates: LatLng(46.9480, 7.4474)),
  ManualLocation(name: 'Lausanne', coordinates: LatLng(46.5197, 6.6323)),
];
