import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../data/models/location.dart';
import '../../data/models/product_category.dart';
import '../../providers/filter_provider.dart';
import '../../providers/location_provider.dart';
import '../../providers/manual_location_provider.dart';
import '../../widgets/filter_bottom_sheet.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final _mapController = MapController();
  Location? _selectedLocation;

  /// Whether the user is in "pin setzen" mode
  bool _pinMode = false;

  /// The pin the user has dropped (not yet confirmed)
  LatLng? _droppedPin;

  @override
  Widget build(BuildContext context) {
    final locationsAsync = ref.watch(nearbyLocationsProvider);
    final posAsync = ref.watch(userPositionProvider);
    final filters = ref.watch(filterProvider);
    final manualLocation = ref.watch(manualLocationProvider);

    final center = manualLocation?.coordinates ??
        posAsync.valueOrNull ??
        const LatLng(48.1351, 11.5820);

    final bottomPad = _droppedPin != null
        ? 180.0
        : _selectedLocation != null
            ? 180.0
            : PrimalSpacing.xl;

    return Scaffold(
      body: Stack(
        children: [
          // ── Map ────────────────────────────────────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: center,
              initialZoom: AppConstants.defaultMapZoom,
              onTap: (_, point) {
                if (_pinMode) {
                  // In pin mode: drop pin at tapped position
                  setState(() {
                    _droppedPin = point;
                    _selectedLocation = null;
                  });
                } else {
                  setState(() => _selectedLocation = null);
                }
              },
            ),
            children: [
              TileLayer(
                urlTemplate: AppConstants.osmTileUrl,
                userAgentPackageName: 'com.primal.location',
                tileProvider: NetworkTileProvider(),
              ),

              // GPS position circle
              if (posAsync.valueOrNull != null && !_pinMode)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: posAsync.valueOrNull!,
                      radius: 10,
                      color: PrimalColors.primary.withOpacity(0.3),
                      borderColor: PrimalColors.primary,
                      borderStrokeWidth: 2,
                      useRadiusInMeter: false,
                    ),
                  ],
                ),

              // Dropped pin marker
              if (_droppedPin != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _droppedPin!,
                      width: 48,
                      height: 64,
                      alignment: Alignment.topCenter,
                      child: const _DroppedPinWidget(),
                    ),
                  ],
                ),

              // Location markers (hidden in pin mode to reduce clutter)
              if (!_pinMode)
                MarkerLayer(
                  markers: locationsAsync.valueOrNull
                          ?.map((loc) => _buildMarker(loc))
                          .toList() ??
                      [],
                ),
            ],
          ),

          // ── Pin-mode banner ────────────────────────────────────────────────
          if (_pinMode)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                color: PrimalColors.secondary.withOpacity(0.95),
                padding: EdgeInsets.fromLTRB(
                  PrimalSpacing.md,
                  MediaQuery.of(context).padding.top + PrimalSpacing.sm,
                  PrimalSpacing.md,
                  PrimalSpacing.sm,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.touch_app,
                        color: Colors.white, size: 20),
                    const SizedBox(width: PrimalSpacing.sm),
                    Expanded(
                      child: Text(
                        'Karte antippen um Standort zu setzen',
                        style: PrimalTextStyles.labelMd
                            .copyWith(color: Colors.white),
                      ),
                    ),
                    GestureDetector(
                      onTap: _cancelPinMode,
                      child: const Icon(Icons.close,
                          color: Colors.white, size: 22),
                    ),
                  ],
                ),
              ),
            ),

          // ── Top controls (hidden in pin mode) ──────────────────────────────
          if (!_pinMode)
            Positioned(
              top: MediaQuery.of(context).padding.top + PrimalSpacing.sm,
              left: PrimalSpacing.md,
              right: PrimalSpacing.md,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => context.push('/search'),
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: PrimalColors.bgSurface,
                          borderRadius:
                              BorderRadius.circular(PrimalRadius.md),
                          boxShadow: PrimalShadows.card,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: PrimalSpacing.md),
                        child: Row(
                          children: [
                            const Icon(Icons.search,
                                color: PrimalColors.textTertiary, size: 20),
                            const SizedBox(width: PrimalSpacing.sm),
                            Text(
                              'Suchen…',
                              style: PrimalTextStyles.bodyMd.copyWith(
                                color: PrimalColors.textTertiary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: PrimalSpacing.sm),
                  GestureDetector(
                    onTap: () => FilterBottomSheet.show(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: filters.hasActiveFilters
                            ? PrimalColors.primary
                            : PrimalColors.bgSurface,
                        borderRadius:
                            BorderRadius.circular(PrimalRadius.md),
                        boxShadow: PrimalShadows.card,
                      ),
                      child: Icon(
                        Icons.tune,
                        color: filters.hasActiveFilters
                            ? Colors.white
                            : PrimalColors.textPrimary,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ── Right-side FABs ────────────────────────────────────────────────
          Positioned(
            bottom: bottomPad,
            right: PrimalSpacing.md,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // "Standort setzen" toggle
                FloatingActionButton.small(
                  heroTag: 'pin_mode',
                  backgroundColor: _pinMode
                      ? PrimalColors.secondary
                      : PrimalColors.bgSurface,
                  foregroundColor:
                      _pinMode ? Colors.white : PrimalColors.primary,
                  tooltip: 'Standort auf Karte setzen',
                  onPressed: () => setState(() {
                    _pinMode = !_pinMode;
                    if (!_pinMode) _droppedPin = null;
                    _selectedLocation = null;
                  }),
                  child: const Icon(Icons.pin_drop_outlined),
                ),
                const SizedBox(height: PrimalSpacing.sm),
                // GPS button
                FloatingActionButton.small(
                  heroTag: 'my_location',
                  backgroundColor: PrimalColors.bgSurface,
                  foregroundColor: PrimalColors.primary,
                  onPressed: () {
                    final pos = posAsync.valueOrNull;
                    if (pos != null) {
                      _mapController.move(pos, 13.0);
                    }
                  },
                  child: const Icon(Icons.my_location),
                ),
              ],
            ),
          ),

          // ── Dropped pin confirmation card ──────────────────────────────────
          if (_droppedPin != null)
            Positioned(
              bottom: PrimalSpacing.lg,
              left: PrimalSpacing.md,
              right: PrimalSpacing.md,
              child: _PinConfirmCard(
                pin: _droppedPin!,
                onConfirm: () {
                  ref.read(manualLocationProvider.notifier).set(
                        ManualLocation(
                          name: 'Gewählter Standort',
                          coordinates: _droppedPin!,
                        ),
                      );
                  _cancelPinMode();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Standort gesetzt — Orte werden aktualisiert',
                        style: PrimalTextStyles.bodyMd
                            .copyWith(color: Colors.white),
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                onCancel: () => setState(() => _droppedPin = null),
              ),
            ),

          // ── Location preview card (normal mode) ────────────────────────────
          if (_selectedLocation != null && _droppedPin == null)
            Positioned(
              bottom: PrimalSpacing.lg,
              left: PrimalSpacing.md,
              right: PrimalSpacing.md,
              child: _LocationPreviewCard(
                location: _selectedLocation!,
                onClose: () => setState(() => _selectedLocation = null),
              ),
            ),
        ],
      ),
    );
  }

  void _cancelPinMode() {
    setState(() {
      _pinMode = false;
      _droppedPin = null;
    });
  }

  Marker _buildMarker(Location loc) {
    return Marker(
      point: loc.coordinates,
      width: 44,
      height: 44,
      child: GestureDetector(
        onTap: () => setState(() => _selectedLocation = loc),
        child: Container(
          decoration: BoxDecoration(
            color: loc.category.markerColor,
            shape: BoxShape.circle,
            boxShadow: PrimalShadows.mapMarker,
            border: Border.all(
              color: Colors.white,
              width: _selectedLocation?.id == loc.id ? 3 : 1.5,
            ),
          ),
          child: Center(
            child: Text(
              loc.category.emoji,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _DroppedPinWidget extends StatelessWidget {
  const _DroppedPinWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: PrimalColors.secondary,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2.5),
            boxShadow: PrimalShadows.mapMarker,
          ),
          child: const Icon(Icons.person_pin,
              color: Colors.white, size: 20),
        ),
        // Pin stem
        Container(
          width: 3,
          height: 12,
          decoration: BoxDecoration(
            color: PrimalColors.secondary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Container(
          width: 8,
          height: 4,
          decoration: BoxDecoration(
            color: PrimalColors.secondary.withOpacity(0.4),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}

class _PinConfirmCard extends StatelessWidget {
  const _PinConfirmCard({
    required this.pin,
    required this.onConfirm,
    required this.onCancel,
  });

  final LatLng pin;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimalColors.bgSurface,
        borderRadius: PrimalRadius.cardRadius,
        boxShadow: PrimalShadows.cardHover,
        border: Border.all(color: PrimalColors.secondary, width: 1.5),
      ),
      padding: const EdgeInsets.all(PrimalSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.pin_drop,
                  color: PrimalColors.secondary, size: 20),
              const SizedBox(width: PrimalSpacing.sm),
              Expanded(
                child: Text(
                  'Standort setzen',
                  style: PrimalTextStyles.h3,
                ),
              ),
              GestureDetector(
                onTap: onCancel,
                child: const Icon(Icons.close,
                    size: 18, color: PrimalColors.textTertiary),
              ),
            ],
          ),
          const SizedBox(height: PrimalSpacing.xs),
          Text(
            '${pin.latitude.toStringAsFixed(5)}, '
            '${pin.longitude.toStringAsFixed(5)}',
            style: PrimalTextStyles.monoSm,
          ),
          const SizedBox(height: PrimalSpacing.md),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onCancel,
                  child: const Text('Abbrechen'),
                ),
              ),
              const SizedBox(width: PrimalSpacing.sm),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onConfirm,
                  icon: const Icon(Icons.check, size: 18),
                  label: const Text('Verwenden'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocationPreviewCard extends StatelessWidget {
  const _LocationPreviewCard({
    required this.location,
    required this.onClose,
  });

  final Location location;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/location/${location.id}'),
      child: Container(
        decoration: BoxDecoration(
          color: PrimalColors.bgSurface,
          borderRadius: PrimalRadius.cardRadius,
          boxShadow: PrimalShadows.cardHover,
        ),
        padding: const EdgeInsets.all(PrimalSpacing.md),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: location.category.markerColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(PrimalRadius.md),
              ),
              child: Center(
                child: Text(
                  location.category.emoji,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
            const SizedBox(width: PrimalSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(location.name, style: PrimalTextStyles.h3),
                  const SizedBox(height: 2),
                  Text(
                    location.address,
                    style: PrimalTextStyles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (location.isOpen != null) ...[
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: location.isOpen!
                                ? PrimalColors.success
                                : PrimalColors.error,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          location.isOpen! ? 'Geöffnet' : 'Geschlossen',
                          style: PrimalTextStyles.labelSm,
                        ),
                        const SizedBox(width: PrimalSpacing.sm),
                      ],
                      if (location.distanzFormatiert.isNotEmpty)
                        Text(
                          location.distanzFormatiert,
                          style: PrimalTextStyles.monoSm.copyWith(
                            color: PrimalColors.secondary,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                GestureDetector(
                  onTap: onClose,
                  child: const Icon(Icons.close,
                      size: 18, color: PrimalColors.textTertiary),
                ),
                const SizedBox(height: PrimalSpacing.md),
                const Icon(Icons.arrow_forward_ios,
                    size: 16, color: PrimalColors.textTertiary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
