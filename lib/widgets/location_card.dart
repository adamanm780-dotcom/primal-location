import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/router/app_router.dart';
import '../core/theme/text_styles.dart';
import '../core/theme/tokens.dart';
import '../data/models/location.dart';
import '../data/models/product_category.dart';
import '../providers/favorites_provider.dart';
import 'safety_warning_card.dart';

/// Standard location card used in the Discover list and Favorites screen.
class LocationCard extends ConsumerWidget {
  const LocationCard({
    super.key,
    required this.location,
    this.onTap,
  });

  final Location location;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(
      favoritesProvider.select((favs) => favs.contains(location.id)),
    );

    return GestureDetector(
      onTap: onTap ?? () => context.push('/location/${location.id}'),
      child: Container(
        decoration: BoxDecoration(
          color: PrimalColors.bgSurface,
          borderRadius: PrimalRadius.cardRadius,
          border: Border.all(color: PrimalColors.border),
          boxShadow: PrimalShadows.card,
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image / Category banner ───────────────────────────────────
            _ImageBanner(location: location),

            // ── Content ───────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(PrimalSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Favorite button
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          location.name,
                          style: PrimalTextStyles.h3,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      _FavoriteButton(
                        locationId: location.id,
                        isFavorite: isFav,
                      ),
                    ],
                  ),
                  const SizedBox(height: PrimalSpacing.xxs),

                  // Address + distance
                  Row(
                    children: [
                      const Icon(
                        Icons.place_outlined,
                        size: 14,
                        color: PrimalColors.textTertiary,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          location.address,
                          style: PrimalTextStyles.caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (location.distanzFormatiert.isNotEmpty) ...[
                        const SizedBox(width: PrimalSpacing.xs),
                        Text(
                          location.distanzFormatiert,
                          style: PrimalTextStyles.monoSm.copyWith(
                            color: PrimalColors.secondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: PrimalSpacing.xs),

                  // Short description
                  if (location.shortDescription != null) ...[
                    Text(
                      location.shortDescription!,
                      style: PrimalTextStyles.bodySm,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: PrimalSpacing.sm),
                  ],

                  // Product chips
                  if (location.products.isNotEmpty)
                    _ProductChips(products: location.products),

                  // Safety badge (compact)
                  if (location.hatSafetyProdukt) ...[
                    const SizedBox(height: PrimalSpacing.xs),
                    SafetyWarningCard(
                      product: _primarySafetyProduct(location),
                      compact: true,
                    ),
                  ],

                  const SizedBox(height: PrimalSpacing.xs),

                  // Footer: trust level + open status
                  _CardFooter(location: location),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  ProductTag _primarySafetyProduct(Location l) {
    if (l.hatRohmilch) return ProductTag.rohmilch;
    if (l.hatWildfleisch) return ProductTag.wildfleisch;
    if (l.hatColostrum) return ProductTag.colostrum;
    return ProductTag.blut;
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _ImageBanner extends StatelessWidget {
  const _ImageBanner({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    final hasImage = location.thumbnailUrl.isNotEmpty;

    return Stack(
      children: [
        Container(
          height: 140,
          width: double.infinity,
          color: location.category.markerColor.withOpacity(0.12),
          child: hasImage
              ? Image.network(
                  location.thumbnailUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _placeholder(),
                )
              : _placeholder(),
        ),
        // Category chip overlay
        Positioned(
          top: PrimalSpacing.sm,
          left: PrimalSpacing.sm,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: PrimalSpacing.sm,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: PrimalColors.bgSurface.withOpacity(0.92),
              borderRadius: BorderRadius.circular(PrimalRadius.full),
              border: Border.all(color: PrimalColors.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  location.category.emoji,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(width: 4),
                Text(
                  location.category.label,
                  style: PrimalTextStyles.labelSm,
                ),
              ],
            ),
          ),
        ),
        // Top-right badges: verified + hidden gem + country
        Positioned(
          top: PrimalSpacing.sm,
          right: PrimalSpacing.sm,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (location.isHiddenGem)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: PrimalColors.secondary,
                    borderRadius: BorderRadius.circular(PrimalRadius.full),
                  ),
                  child: const Text('💎',
                      style: TextStyle(fontSize: 11)),
                ),
              if (location.isVerified)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: PrimalColors.success,
                    borderRadius: BorderRadius.circular(PrimalRadius.full),
                  ),
                  child: const Icon(
                    Icons.verified_outlined,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: PrimalColors.bgSurface.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(PrimalRadius.full),
                  border: Border.all(color: PrimalColors.border),
                ),
                child: Text(
                  _countryFlag(location.country),
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _placeholder() => Center(
        child: Text(
          location.category.emoji,
          style: const TextStyle(fontSize: 48),
        ),
      );

  String _countryFlag(String country) {
    switch (country) {
      case 'DE':
        return '🇩🇪';
      case 'AT':
        return '🇦🇹';
      case 'CH':
        return '🇨🇭';
      default:
        return '🌍';
    }
  }
}

class _FavoriteButton extends ConsumerWidget {
  const _FavoriteButton({
    required this.locationId,
    required this.isFavorite,
  });
  final String locationId;
  final bool isFavorite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => ref.read(favoritesProvider.notifier).toggle(locationId),
      child: Padding(
        padding: const EdgeInsets.only(left: PrimalSpacing.xs),
        child: Icon(
          isFavorite ? Icons.bookmark : Icons.bookmark_border,
          color: isFavorite ? PrimalColors.secondary : PrimalColors.textTertiary,
          size: 22,
        ),
      ),
    );
  }
}

class _ProductChips extends StatelessWidget {
  const _ProductChips({required this.products});
  final List<ProductTag> products;

  @override
  Widget build(BuildContext context) {
    final visible = products.take(4).toList();
    return Wrap(
      spacing: PrimalSpacing.xxs,
      runSpacing: PrimalSpacing.xxs,
      children: [
        for (final p in visible)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: p.requiresSafetyWarning
                  ? PrimalColors.warningMuted
                  : PrimalColors.primaryMuted,
              borderRadius: BorderRadius.circular(PrimalRadius.full),
            ),
            child: Text(
              p.label,
              style: PrimalTextStyles.labelSm.copyWith(
                color: p.requiresSafetyWarning
                    ? PrimalColors.warning
                    : PrimalColors.primary,
              ),
            ),
          ),
        if (products.length > 4)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: PrimalColors.bgElevated,
              borderRadius: BorderRadius.circular(PrimalRadius.full),
              border: Border.all(color: PrimalColors.border),
            ),
            child: Text(
              '+${products.length - 4}',
              style: PrimalTextStyles.labelSm,
            ),
          ),
      ],
    );
  }
}

class _CardFooter extends StatelessWidget {
  const _CardFooter({required this.location});
  final Location location;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Open/Closed status
        if (location.isOpen != null) ...[
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: location.isOpen! ? PrimalColors.success : PrimalColors.error,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            location.isOpen! ? 'Geöffnet' : 'Geschlossen',
            style: PrimalTextStyles.labelSm.copyWith(
              color: location.isOpen!
                  ? PrimalColors.success
                  : PrimalColors.textTertiary,
            ),
          ),
          const SizedBox(width: PrimalSpacing.md),
        ],
        // Trust level
        Icon(
          _trustIcon(location.trustLevel),
          size: 13,
          color: location.trustLevel.color,
        ),
        const SizedBox(width: 3),
        Text(
          location.trustLevel.label,
          style: PrimalTextStyles.caption,
        ),
      ],
    );
  }

  IconData _trustIcon(TrustLevel level) {
    if (level.score >= 0.8) return Icons.verified_outlined;
    if (level.score >= 0.5) return Icons.check_circle_outline;
    return Icons.info_outline;
  }
}
