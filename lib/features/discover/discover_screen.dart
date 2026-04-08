import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../data/models/product_category.dart';
import '../../providers/filter_provider.dart';
import '../../providers/location_provider.dart';
import '../../providers/manual_location_provider.dart';
import '../../widgets/filter_bottom_sheet.dart';
import '../../widgets/location_card.dart';
import '../../widgets/location_selector_sheet.dart';

class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationsAsync = ref.watch(nearbyLocationsProvider);
    final filters = ref.watch(filterProvider);
    final manualLocation = ref.watch(manualLocationProvider);

    return Scaffold(
      backgroundColor: PrimalColors.bgBase,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ─────────────────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            floating: false,
            backgroundColor: PrimalColors.bgBase,
            elevation: 0,
            scrolledUnderElevation: 1,
            surfaceTintColor: Colors.transparent,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Primal Location',
                  style: PrimalTextStyles.displayMd.copyWith(
                    color: PrimalColors.primary,
                  ),
                ),
                // ── Location indicator ─────────────────────────────────
                GestureDetector(
                  onTap: () => LocationSelectorSheet.show(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        manualLocation != null
                            ? Icons.location_city_outlined
                            : Icons.my_location,
                        size: 12,
                        color: manualLocation != null
                            ? PrimalColors.secondary
                            : PrimalColors.textTertiary,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        manualLocation?.name ?? 'Aktueller Standort',
                        style: PrimalTextStyles.caption.copyWith(
                          color: manualLocation != null
                              ? PrimalColors.secondary
                              : PrimalColors.textTertiary,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 13,
                        color: manualLocation != null
                            ? PrimalColors.secondary
                            : PrimalColors.textTertiary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              // Filter button with badge
              Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    icon: const Icon(Icons.tune),
                    onPressed: () => FilterBottomSheet.show(context),
                  ),
                  if (filters.hasActiveFilters)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: PrimalColors.secondary,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${filters.activeFilterCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: _SearchBar(),
            ),
          ),

          // ── Category quick-filters ───────────────────────────────────────
          SliverToBoxAdapter(
            child: _CategoryBar(),
          ),

          // ── Locations list ───────────────────────────────────────────────
          locationsAsync.when(
            loading: () => SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) => Padding(
                  padding: const EdgeInsets.fromLTRB(
                    PrimalSpacing.md,
                    0,
                    PrimalSpacing.md,
                    PrimalSpacing.sm,
                  ),
                  child: _ShimmerCard(),
                ),
                childCount: 4,
              ),
            ),
            error: (e, _) => SliverToBoxAdapter(
              child: _ErrorState(message: e.toString()),
            ),
            data: (locations) {
              if (locations.isEmpty) {
                return const SliverToBoxAdapter(child: _EmptyState());
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) {
                    if (i == 0) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(
                          PrimalSpacing.md,
                          PrimalSpacing.md,
                          PrimalSpacing.md,
                          PrimalSpacing.xxs,
                        ),
                        child: Text(
                          '${locations.length} Orte in deiner Nähe',
                          style: PrimalTextStyles.labelMd.copyWith(
                            color: PrimalColors.textSecondary,
                          ),
                        ),
                      );
                    }
                    final loc = locations[i - 1];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(
                        PrimalSpacing.md,
                        PrimalSpacing.xs,
                        PrimalSpacing.md,
                        0,
                      ),
                      child: LocationCard(location: loc),
                    );
                  },
                  childCount: locations.length + 1,
                ),
              );
            },
          ),

          const SliverPadding(
            padding: EdgeInsets.only(bottom: PrimalSpacing.xxxl),
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        PrimalSpacing.md,
        0,
        PrimalSpacing.md,
        PrimalSpacing.sm,
      ),
      child: GestureDetector(
        onTap: () => context.push(AppRoutes.search),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: PrimalColors.bgElevated,
            borderRadius: BorderRadius.circular(PrimalRadius.md),
            border: Border.all(color: PrimalColors.border),
          ),
          padding: const EdgeInsets.symmetric(horizontal: PrimalSpacing.md),
          child: Row(
            children: [
              const Icon(
                Icons.search,
                color: PrimalColors.textTertiary,
                size: 20,
              ),
              const SizedBox(width: PrimalSpacing.sm),
              Text(
                'Suche: Rohmilch, Hofladen, Wildfleisch…',
                style: PrimalTextStyles.bodyMd.copyWith(
                  color: PrimalColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryBar extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(filterProvider);
    final notifier = ref.read(filterProvider.notifier);

    // Each chip: (emoji, label, isActive, onTap)
    final chips = <(String, String, bool, VoidCallback)>[
      ('🥛', 'Rohmilch', filters.hatRohmilch, () => notifier.setRohmilch(!filters.hatRohmilch)),
      ('🦌', 'Wildfleisch', filters.hatWildfleisch, () => notifier.setWildfleisch(!filters.hatWildfleisch)),
      ('🌾', 'Bauernhof', filters.categories.contains(LocationCategory.bio_bauernhof), () => notifier.toggleCategory(LocationCategory.bio_bauernhof)),
      ('🥛', 'Milchautomat', filters.categories.contains(LocationCategory.milchautomat), () => notifier.toggleCategory(LocationCategory.milchautomat)),
      ('🌱', 'Demeter', filters.nurDemeter, () => notifier.setNurDemeter(!filters.nurDemeter)),
      ('🐟', 'Fisch', filters.hatFisch, () => notifier.setFisch(!filters.hatFisch)),
      ('🧀', 'Käserei', filters.categories.contains(LocationCategory.kaeserei), () => notifier.toggleCategory(LocationCategory.kaeserei)),
      ('🍯', 'Imkerei', filters.categories.contains(LocationCategory.imkerei), () => notifier.toggleCategory(LocationCategory.imkerei)),
    ];

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: PrimalSpacing.md),
        itemCount: chips.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: PrimalSpacing.xs),
        itemBuilder: (_, i) {
          final (emoji, label, isActive, onTap) = chips[i];

          return GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: PrimalSpacing.md,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? PrimalColors.primaryMuted
                    : PrimalColors.bgSurface,
                borderRadius: BorderRadius.circular(PrimalRadius.full),
                border: Border.all(
                  color:
                      isActive ? PrimalColors.primary : PrimalColors.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: PrimalTextStyles.labelMd.copyWith(
                      color: isActive
                          ? PrimalColors.primary
                          : PrimalColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PrimalSpacing.xxxl),
      child: Column(
        children: [
          const Text('🌿', style: TextStyle(fontSize: 56)),
          const SizedBox(height: PrimalSpacing.lg),
          Text(
            'Keine Orte gefunden',
            style: PrimalTextStyles.h2,
          ),
          const SizedBox(height: PrimalSpacing.sm),
          Text(
            'Versuche den Umkreis zu vergrößern oder Filter zurückzusetzen.',
            style: PrimalTextStyles.bodyMd.copyWith(
              color: PrimalColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PrimalSpacing.xl),
      child: Column(
        children: [
          const Icon(
            Icons.wifi_off_rounded,
            color: PrimalColors.textTertiary,
            size: 48,
          ),
          const SizedBox(height: PrimalSpacing.md),
          Text('Verbindungsfehler', style: PrimalTextStyles.h3),
          const SizedBox(height: PrimalSpacing.xs),
          Text(
            message,
            style: PrimalTextStyles.bodySm,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: PrimalColors.bgElevated,
      highlightColor: PrimalColors.bgSurface,
      child: Container(
        height: 240,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: PrimalRadius.cardRadius,
        ),
      ),
    );
  }
}
