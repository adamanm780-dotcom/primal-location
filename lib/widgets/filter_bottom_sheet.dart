import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/text_styles.dart';
import '../core/theme/tokens.dart';
import '../data/models/product_category.dart';
import '../providers/filter_provider.dart';

/// Full filter bottom sheet — opened from Discover and Map screens.
/// Lets the user filter by category, product type, quality and radius.
class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  ConsumerState<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(filterProvider);
    final notifier = ref.read(filterProvider.notifier);
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: PrimalColors.bgSurface,
            borderRadius: PrimalRadius.bottomSheetRadius,
          ),
          child: Column(
            children: [
              // ── Header ──────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  PrimalSpacing.xl,
                  PrimalSpacing.lg,
                  PrimalSpacing.md,
                  0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Filter', style: PrimalTextStyles.h2),
                    ),
                    if (filters.hasActiveFilters)
                      TextButton(
                        onPressed: () {
                          notifier.reset();
                        },
                        child: Text(
                          'Zurücksetzen (${filters.activeFilterCount})',
                          style: PrimalTextStyles.labelMd.copyWith(
                            color: PrimalColors.error,
                          ),
                        ),
                      ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              Divider(
                color: PrimalColors.divider,
                height: PrimalSpacing.lg,
              ),

              // ── Scrollable content ─────────────────────────────────────
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: PrimalSpacing.xl,
                  ),
                  children: [
                    // Radius
                    _SectionLabel('Umkreis: ${filters.radiusKm.round()} km'),
                    Slider(
                      value: filters.radiusKm,
                      min: 5,
                      max: 100,
                      divisions: 19,
                      activeColor: PrimalColors.primary,
                      inactiveColor: PrimalColors.primaryMuted,
                      onChanged: (v) => notifier.setRadius(v),
                    ),
                    const SizedBox(height: PrimalSpacing.md),

                    // Categories
                    const _SectionLabel('Kategorie'),
                    const SizedBox(height: PrimalSpacing.sm),
                    Wrap(
                      spacing: PrimalSpacing.xs,
                      runSpacing: PrimalSpacing.xs,
                      children: LocationCategory.values.map((cat) {
                        final selected = filters.categories.contains(cat);
                        return FilterChip(
                          label: Text('${cat.emoji} ${cat.label}'),
                          selected: selected,
                          onSelected: (_) => notifier.toggleCategory(cat),
                          selectedColor: PrimalColors.primaryMuted,
                          checkmarkColor: PrimalColors.primary,
                          labelStyle: PrimalTextStyles.labelMd.copyWith(
                            color: selected
                                ? PrimalColors.primary
                                : PrimalColors.textSecondary,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: PrimalSpacing.xl),

                    // Products
                    const _SectionLabel('Produkte'),
                    const SizedBox(height: PrimalSpacing.sm),
                    _SwitchRow(
                      label: 'Rohmilch',
                      value: filters.hatRohmilch,
                      onChanged: notifier.setRohmilch,
                      safetyBadge: true,
                    ),
                    _SwitchRow(
                      label: 'Wildfleisch',
                      value: filters.hatWildfleisch,
                      onChanged: notifier.setWildfleisch,
                      safetyBadge: true,
                    ),
                    _SwitchRow(
                      label: 'Innereien',
                      value: filters.hatInnereien,
                      onChanged: notifier.setInnereien,
                    ),
                    _SwitchRow(
                      label: 'Colostrum',
                      value: filters.hatColostrum,
                      onChanged: notifier.setColostrum,
                      safetyBadge: true,
                    ),
                    _SwitchRow(
                      label: 'Tierblut',
                      value: filters.hatBlut,
                      onChanged: notifier.setBlut,
                      safetyBadge: true,
                    ),
                    _SwitchRow(
                      label: 'Fisch',
                      value: filters.hatFisch,
                      onChanged: notifier.setFisch,
                    ),
                    const SizedBox(height: PrimalSpacing.xl),

                    // Quality
                    const _SectionLabel('Qualität & Status'),
                    const SizedBox(height: PrimalSpacing.sm),
                    _SwitchRow(
                      label: 'Nur Bio-zertifiziert',
                      value: filters.nurBio,
                      onChanged: notifier.setNurBio,
                    ),
                    _SwitchRow(
                      label: 'Nur Demeter',
                      value: filters.nurDemeter,
                      onChanged: notifier.setNurDemeter,
                    ),
                    _SwitchRow(
                      label: 'Nur verifizierte Orte',
                      value: filters.nurVerifiziert,
                      onChanged: notifier.setNurVerifiziert,
                    ),
                    _SwitchRow(
                      label: 'Jetzt geöffnet',
                      value: filters.nurJetztGeoeffnet,
                      onChanged: notifier.setNurJetztGeoeffnet,
                    ),
                    SizedBox(height: bottomPad + PrimalSpacing.xxxl),
                  ],
                ),
              ),

              // ── Apply button ────────────────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(
                  PrimalSpacing.xl,
                  PrimalSpacing.md,
                  PrimalSpacing.xl,
                  bottomPad + PrimalSpacing.md,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      filters.hasActiveFilters
                          ? 'Filter anwenden (${filters.activeFilterCount})'
                          : 'Anwenden',
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: PrimalTextStyles.overline,
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.safetyBadge = false,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool safetyBadge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          if (safetyBadge)
            const Padding(
              padding: EdgeInsets.only(right: 6),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 15,
                color: PrimalColors.safetyIcon,
              ),
            ),
          Expanded(
            child: Text(label, style: PrimalTextStyles.labelLg),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: PrimalColors.primary,
          ),
        ],
      ),
    );
  }
}
