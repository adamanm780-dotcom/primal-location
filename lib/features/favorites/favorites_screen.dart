import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/location_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favIds = ref.watch(favoritesProvider);
    final favsAsync = ref.watch(favoriteLocationsProvider);

    return Scaffold(
      backgroundColor: PrimalColors.bgBase,
      appBar: AppBar(
        title: const Text('Favoriten'),
        centerTitle: false,
        actions: [
          if (favIds.isNotEmpty)
            TextButton(
              onPressed: () => _confirmClear(context, ref),
              child: Text(
                'Alle löschen',
                style: PrimalTextStyles.labelMd.copyWith(
                  color: PrimalColors.error,
                ),
              ),
            ),
        ],
      ),
      body: favIds.isEmpty
          ? const _EmptyFavorites()
          : favsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text(e.toString())),
              data: (locations) => ListView.separated(
                padding: const EdgeInsets.all(PrimalSpacing.md),
                itemCount: locations.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: PrimalSpacing.sm),
                itemBuilder: (_, i) => LocationCard(location: locations[i]),
              ),
            ),
    );
  }

  void _confirmClear(BuildContext context, WidgetRef ref) {
    showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Alle Favoriten löschen?'),
        content: const Text('Diese Aktion kann nicht rückgängig gemacht werden.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () {
              ref.read(favoritesProvider.notifier).clear();
              Navigator.of(context).pop();
            },
            child: Text(
              'Löschen',
              style: PrimalTextStyles.buttonMd.copyWith(
                color: PrimalColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyFavorites extends StatelessWidget {
  const _EmptyFavorites();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PrimalSpacing.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🔖', style: TextStyle(fontSize: 56)),
            const SizedBox(height: PrimalSpacing.lg),
            Text('Noch keine Favoriten', style: PrimalTextStyles.h2),
            const SizedBox(height: PrimalSpacing.sm),
            Text(
              'Tippe auf das Lesezeichen-Symbol bei einem Ort, um ihn hier zu speichern.',
              style: PrimalTextStyles.bodyMd.copyWith(
                color: PrimalColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
