import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../data/models/location.dart';
import '../../data/models/product_category.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/location_provider.dart';
import '../../widgets/safety_warning_card.dart';

class LocationDetailScreen extends ConsumerWidget {
  const LocationDetailScreen({super.key, required this.locationId});
  final String locationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsync = ref.watch(locationDetailProvider(locationId));

    return locationAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) => Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Ort nicht gefunden.')),
      ),
      data: (location) {
        if (location == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Ort nicht gefunden.')),
          );
        }
        return _LocationDetailView(location: location);
      },
    );
  }
}

class _LocationDetailView extends ConsumerWidget {
  const _LocationDetailView({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(
      favoritesProvider.select((s) => s.contains(location.id)),
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Hero image / App bar ─────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: PrimalColors.bgBase,
            foregroundColor: PrimalColors.textPrimary,
            actions: [
              IconButton(
                icon: Icon(
                  isFav ? Icons.bookmark : Icons.bookmark_border,
                  color: isFav ? PrimalColors.secondary : null,
                ),
                onPressed: () =>
                    ref.read(favoritesProvider.notifier).toggle(location.id),
              ),
              const SizedBox(width: PrimalSpacing.xs),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: location.thumbnailUrl.isNotEmpty
                  ? Image.network(location.thumbnailUrl, fit: BoxFit.cover)
                  : Container(
                      color: location.category.markerColor.withOpacity(0.15),
                      child: Center(
                        child: Text(
                          location.category.emoji,
                          style: const TextStyle(fontSize: 80),
                        ),
                      ),
                    ),
            ),
          ),

          // ── Content ──────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(PrimalSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category chip + hidden gem
                  Row(
                    children: [
                      _CategoryChip(location: location),
                      if (location.isHiddenGem) ...[
                        const SizedBox(width: PrimalSpacing.xs),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: PrimalColors.secondary.withOpacity(0.12),
                            borderRadius:
                                BorderRadius.circular(PrimalRadius.full),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('💎',
                                  style: TextStyle(fontSize: 12)),
                              const SizedBox(width: 4),
                              Text(
                                'Geheimtipp',
                                style: PrimalTextStyles.labelMd.copyWith(
                                  color: PrimalColors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: PrimalSpacing.sm),

                  // Name
                  Text(location.name, style: PrimalTextStyles.displayMd),
                  const SizedBox(height: PrimalSpacing.xs),

                  // Address + distance
                  Row(
                    children: [
                      const Icon(Icons.place_outlined,
                          size: 16, color: PrimalColors.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${location.address} · ${location.country}',
                          style: PrimalTextStyles.bodyMd.copyWith(
                            color: PrimalColors.textSecondary,
                          ),
                        ),
                      ),
                      if (location.distanzFormatiert.isNotEmpty)
                        Text(
                          location.distanzFormatiert,
                          style: PrimalTextStyles.monoMd.copyWith(
                            color: PrimalColors.secondary,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: PrimalSpacing.md),

                  // Open status
                  if (location.isOpen != null)
                    _OpenStatus(isOpen: location.isOpen!),

                  const SizedBox(height: PrimalSpacing.lg),

                  // Safety warnings
                  if (location.hatSafetyProdukt) ...[
                    _buildSafetyWarnings(),
                    const SizedBox(height: PrimalSpacing.lg),
                  ],

                  // Description (fallback to shortDescription)
                  if (location.description != null ||
                      location.shortDescription != null) ...[
                    Text(
                      location.description ?? location.shortDescription!,
                      style: PrimalTextStyles.bodyLg,
                    ),
                    const SizedBox(height: PrimalSpacing.xl),
                  ],

                  // Products
                  if (location.products.isNotEmpty) ...[
                    Text('Produkte',
                        style: PrimalTextStyles.overline.copyWith(
                            color: PrimalColors.textSecondary)),
                    const SizedBox(height: PrimalSpacing.sm),
                    _ProductGrid(products: location.products),
                    const SizedBox(height: PrimalSpacing.xl),
                  ],

                  // Opening hours
                  if (location.openingHours.isNotEmpty) ...[
                    Text('Öffnungszeiten',
                        style: PrimalTextStyles.overline.copyWith(
                            color: PrimalColors.textSecondary)),
                    const SizedBox(height: PrimalSpacing.sm),
                    _OpeningHours(hours: location.openingHours),
                    const SizedBox(height: PrimalSpacing.xl),
                  ],

                  // Contact
                  _ContactSection(location: location),
                  const SizedBox(height: PrimalSpacing.xl),

                  // Trust level
                  _TrustBadge(location: location),
                  const SizedBox(height: PrimalSpacing.xl),

                  // Mini map
                  _MiniMap(location: location),
                  const SizedBox(height: PrimalSpacing.xxxl),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Bottom CTA ───────────────────────────────────────────────────────
      bottomNavigationBar: _BottomCta(location: location),
    );
  }

  Widget _buildSafetyWarnings() {
    final safetyProducts = location.products
        .where((p) => p.requiresSafetyWarning)
        .toList();

    return Column(
      children: safetyProducts
          .map((p) => Padding(
                padding: const EdgeInsets.only(bottom: PrimalSpacing.sm),
                child: SafetyWarningCard(product: p),
              ))
          .toList(),
    );
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: location.category.markerColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(PrimalRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(location.category.emoji,
              style: const TextStyle(fontSize: 13)),
          const SizedBox(width: 5),
          Text(
            location.category.label,
            style: PrimalTextStyles.labelMd.copyWith(
              color: location.category.markerColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _OpenStatus extends StatelessWidget {
  const _OpenStatus({required this.isOpen});
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isOpen ? PrimalColors.success : PrimalColors.error,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          isOpen ? 'Jetzt geöffnet' : 'Aktuell geschlossen',
          style: PrimalTextStyles.labelLg.copyWith(
            color: isOpen ? PrimalColors.success : PrimalColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products});
  final List<ProductTag> products;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: PrimalSpacing.xs,
      runSpacing: PrimalSpacing.xs,
      children: products
          .map((p) => Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: PrimalSpacing.sm, vertical: 6),
                decoration: BoxDecoration(
                  color: p.requiresSafetyWarning
                      ? PrimalColors.warningMuted
                      : PrimalColors.primaryMuted,
                  borderRadius: BorderRadius.circular(PrimalRadius.sm),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (p.requiresSafetyWarning)
                      const Padding(
                        padding: EdgeInsets.only(right: 4),
                        child: Icon(
                          Icons.warning_amber_rounded,
                          size: 13,
                          color: PrimalColors.safetyIcon,
                        ),
                      ),
                    Text(
                      p.label,
                      style: PrimalTextStyles.labelMd.copyWith(
                        color: p.requiresSafetyWarning
                            ? PrimalColors.warning
                            : PrimalColors.primary,
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _OpeningHours extends StatelessWidget {
  const _OpeningHours({required this.hours});
  final Map<int, String> hours;

  static const _weekdays = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(7, (i) {
        final day = i + 1;
        final timeStr = hours[day];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: [
              SizedBox(
                width: 32,
                child: Text(_weekdays[i], style: PrimalTextStyles.labelMd),
              ),
              Text(
                timeStr ?? 'Geschlossen',
                style: PrimalTextStyles.bodyMd.copyWith(
                  color: timeStr != null
                      ? PrimalColors.textPrimary
                      : PrimalColors.textTertiary,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    final hasContact = location.website != null ||
        location.phone != null ||
        location.email != null;

    if (!hasContact) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Kontakt',
            style: PrimalTextStyles.overline
                .copyWith(color: PrimalColors.textSecondary)),
        const SizedBox(height: PrimalSpacing.sm),
        if (location.website != null)
          _ContactRow(
            icon: Icons.language,
            text: location.website!,
            onTap: () => launchUrl(Uri.parse(location.website!)),
          ),
        if (location.phone != null)
          _ContactRow(
            icon: Icons.phone_outlined,
            text: location.phone!,
            onTap: () => launchUrl(Uri.parse('tel:${location.phone}')),
          ),
        if (location.email != null)
          _ContactRow(
            icon: Icons.email_outlined,
            text: location.email!,
            onTap: () => launchUrl(Uri.parse('mailto:${location.email}')),
          ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 18, color: PrimalColors.primary),
            const SizedBox(width: PrimalSpacing.sm),
            Expanded(
              child: Text(
                text,
                style: PrimalTextStyles.bodyMd
                    .copyWith(color: PrimalColors.primary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustBadge extends StatelessWidget {
  const _TrustBadge({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(PrimalSpacing.md),
      decoration: BoxDecoration(
        color: PrimalColors.bgElevated,
        borderRadius: PrimalRadius.cardRadius,
        border: Border.all(color: PrimalColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.verified_outlined,
                color: location.trustLevel.color,
                size: 20,
              ),
              const SizedBox(width: PrimalSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Datenquelle', style: PrimalTextStyles.labelMd),
                    Text(
                      location.trustLevel.label,
                      style: PrimalTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
              // Confidence badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _confidenceColor(location.confidenceLevel)
                      .withOpacity(0.12),
                  borderRadius: BorderRadius.circular(PrimalRadius.full),
                ),
                child: Text(
                  _confidenceLabel(location.confidenceLevel),
                  style: PrimalTextStyles.labelSm.copyWith(
                    color: _confidenceColor(location.confidenceLevel),
                  ),
                ),
              ),
            ],
          ),
          // Evidence text
          if (location.evidenceText != null) ...[
            const SizedBox(height: PrimalSpacing.sm),
            Text(
              location.evidenceText!,
              style: PrimalTextStyles.bodySm.copyWith(
                color: PrimalColors.textSecondary,
                fontStyle: FontStyle.italic,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          // Data origin
          if (location.dataOrigin != null) ...[
            const SizedBox(height: PrimalSpacing.xs),
            Text(
              'Herkunft: ${location.dataOrigin}',
              style: PrimalTextStyles.monoSm,
            ),
          ],
        ],
      ),
    );
  }

  Color _confidenceColor(String level) {
    switch (level) {
      case 'high':
        return PrimalColors.success;
      case 'medium':
        return PrimalColors.warning;
      default:
        return PrimalColors.textTertiary;
    }
  }

  String _confidenceLabel(String level) {
    switch (level) {
      case 'high':
        return 'Hohe Sicherheit';
      case 'medium':
        return 'Mittel';
      default:
        return 'Niedrig';
    }
  }
}

class _MiniMap extends StatelessWidget {
  const _MiniMap({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: PrimalRadius.cardRadius,
      child: SizedBox(
        height: 160,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: location.coordinates,
            initialZoom: AppConstants.detailMapZoom,
            interactionOptions:
                const InteractionOptions(flags: InteractiveFlag.none),
          ),
          children: [
            TileLayer(
              urlTemplate: AppConstants.osmTileUrl,
              userAgentPackageName: 'com.primal.location',
              tileProvider: NetworkTileProvider(),
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: location.coordinates,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: location.category.markerColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        location.category.emoji,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomCta extends StatelessWidget {
  const _BottomCta({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        PrimalSpacing.xl,
        PrimalSpacing.md,
        PrimalSpacing.xl,
        MediaQuery.of(context).padding.bottom + PrimalSpacing.md,
      ),
      decoration: BoxDecoration(
        color: PrimalColors.bgSurface,
        border: const Border(
          top: BorderSide(color: PrimalColors.border, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          if (location.phone != null) ...[
            OutlinedButton.icon(
              onPressed: () =>
                  launchUrl(Uri.parse('tel:${location.phone}')),
              icon: const Icon(Icons.phone, size: 18),
              label: const Text('Anrufen'),
            ),
            const SizedBox(width: PrimalSpacing.sm),
          ],
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => launchUrl(Uri.parse(
                'https://maps.google.com/?q=${location.coordinates.latitude},${location.coordinates.longitude}',
              )),
              icon: const Icon(Icons.directions, size: 18),
              label: const Text('Route'),
            ),
          ),
        ],
      ),
    );
  }
}
