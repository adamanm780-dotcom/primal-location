import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/text_styles.dart';
import '../core/theme/tokens.dart';
import '../providers/manual_location_provider.dart';

class LocationSelectorSheet extends ConsumerStatefulWidget {
  const LocationSelectorSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const LocationSelectorSheet(),
    );
  }

  @override
  ConsumerState<LocationSelectorSheet> createState() =>
      _LocationSelectorSheetState();
}

class _LocationSelectorSheetState
    extends ConsumerState<LocationSelectorSheet> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(manualLocationProvider);
    final bottomPad = MediaQuery.of(context).padding.bottom;

    final filtered = _search.isEmpty
        ? dachCities
        : dachCities
            .where((c) =>
                c.name.toLowerCase().contains(_search.toLowerCase()))
            .toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: PrimalColors.bgSurface,
            borderRadius: PrimalRadius.bottomSheetRadius,
          ),
          child: Column(
            children: [
              // ── Handle ────────────────────────────────────────────────
              const SizedBox(height: PrimalSpacing.sm),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: PrimalColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: PrimalSpacing.lg),

              // ── Header ────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: PrimalSpacing.xl),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Standort wählen',
                          style: PrimalTextStyles.h2),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: PrimalSpacing.sm),

              // ── Search field ──────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: PrimalSpacing.xl),
                child: TextField(
                  autofocus: false,
                  decoration: InputDecoration(
                    hintText: 'Stadt suchen…',
                    prefixIcon: const Icon(Icons.search,
                        color: PrimalColors.textTertiary, size: 20),
                    suffixIcon: _search.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () =>
                                setState(() => _search = ''),
                          )
                        : null,
                  ),
                  onChanged: (v) => setState(() => _search = v),
                ),
              ),
              const SizedBox(height: PrimalSpacing.md),

              // ── GPS Option ────────────────────────────────────────────
              if (_search.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: PrimalSpacing.xl),
                  child: _CityTile(
                    icon: Icons.my_location,
                    label: 'Automatisch (GPS)',
                    subtitle: current == null
                        ? 'Aktuell aktiv'
                        : 'Auf GPS zurücksetzen',
                    isActive: current == null,
                    onTap: () {
                      ref
                          .read(manualLocationProvider.notifier)
                          .clear();
                      Navigator.of(context).pop();
                    },
                  ),
                ),

              if (_search.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: PrimalSpacing.xl,
                      vertical: PrimalSpacing.sm),
                  child: Divider(color: PrimalColors.divider),
                ),

              // ── City list ─────────────────────────────────────────────
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.fromLTRB(
                    PrimalSpacing.xl,
                    0,
                    PrimalSpacing.xl,
                    bottomPad + PrimalSpacing.xl,
                  ),
                  itemCount: filtered.isEmpty ? 1 : filtered.length,
                  itemBuilder: (_, i) {
                    if (filtered.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(PrimalSpacing.xl),
                          child: Text(
                            'Keine Stadt gefunden für „$_search"',
                            style: PrimalTextStyles.bodyMd.copyWith(
                              color: PrimalColors.textSecondary,
                            ),
                          ),
                        ),
                      );
                    }
                    final city = filtered[i];
                    final isActive = current?.name == city.name;
                    return _CityTile(
                      icon: Icons.location_city_outlined,
                      label: city.name,
                      isActive: isActive,
                      onTap: () {
                        ref
                            .read(manualLocationProvider.notifier)
                            .set(city);
                        Navigator.of(context).pop();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CityTile extends StatelessWidget {
  const _CityTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: PrimalSpacing.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: PrimalSpacing.md,
          vertical: PrimalSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? PrimalColors.primaryMuted
              : PrimalColors.bgElevated,
          borderRadius: BorderRadius.circular(PrimalRadius.md),
          border: Border.all(
            color: isActive ? PrimalColors.primary : PrimalColors.border,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isActive
                  ? PrimalColors.primary
                  : PrimalColors.textSecondary,
            ),
            const SizedBox(width: PrimalSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: PrimalTextStyles.labelLg.copyWith(
                      color: isActive
                          ? PrimalColors.primary
                          : PrimalColors.textPrimary,
                    ),
                  ),
                  if (subtitle != null)
                    Text(subtitle!,
                        style: PrimalTextStyles.caption),
                ],
              ),
            ),
            if (isActive)
              const Icon(
                Icons.check_circle,
                size: 18,
                color: PrimalColors.primary,
              ),
          ],
        ),
      ),
    );
  }
}
