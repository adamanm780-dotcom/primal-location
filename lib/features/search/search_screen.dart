import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../providers/location_provider.dart';
import '../../widgets/location_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Auto-focus on open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultsAsync = ref.watch(searchResultsProvider);
    final query = ref.watch(searchQueryProvider);

    return Scaffold(
      backgroundColor: PrimalColors.bgBase,
      appBar: AppBar(
        backgroundColor: PrimalColors.bgBase,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            ref.read(searchQueryProvider.notifier).state = '';
            Navigator.of(context).pop();
          },
        ),
        title: TextField(
          controller: _controller,
          focusNode: _focusNode,
          decoration: InputDecoration(
            hintText: 'Rohmilch, Hofladen, Wildfleisch…',
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            hintStyle: PrimalTextStyles.bodyMd.copyWith(
              color: PrimalColors.textTertiary,
            ),
            suffixIcon: query.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () {
                      _controller.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                    },
                  )
                : null,
          ),
          style: PrimalTextStyles.bodyLg,
          onChanged: (v) =>
              ref.read(searchQueryProvider.notifier).state = v,
          textInputAction: TextInputAction.search,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Quick suggestion chips ────────────────────────────────────
          if (query.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                PrimalSpacing.md,
                PrimalSpacing.sm,
                PrimalSpacing.md,
                0,
              ),
              child: _SuggestionChips(onSelected: (s) {
                _controller.text = s;
                ref.read(searchQueryProvider.notifier).state = s;
              }),
            ),

          // ── Results ───────────────────────────────────────────────────
          Expanded(
            child: query.isEmpty
                ? const _EmptyQuery()
                : resultsAsync.when(
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    error: (e, _) => Center(child: Text(e.toString())),
                    data: (locations) {
                      if (locations.isEmpty) {
                        return _NoResults(query: query);
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.all(PrimalSpacing.md),
                        itemCount: locations.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: PrimalSpacing.sm),
                        itemBuilder: (_, i) =>
                            LocationCard(location: locations[i]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionChips extends StatelessWidget {
  const _SuggestionChips({required this.onSelected});
  final ValueChanged<String> onSelected;

  static const _suggestions = [
    'Rohmilch',
    'Wildfleisch',
    'Hofladen',
    'Milchautomat',
    'Innereien',
    'Demeter',
    'Rohhonig',
    'Fisch',
    'Eier',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BELIEBTE SUCHEN',
          style: PrimalTextStyles.overline,
        ),
        const SizedBox(height: PrimalSpacing.sm),
        Wrap(
          spacing: PrimalSpacing.xs,
          runSpacing: PrimalSpacing.xs,
          children: _suggestions
              .map((s) => GestureDetector(
                    onTap: () => onSelected(s),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: PrimalSpacing.sm, vertical: 6),
                      decoration: BoxDecoration(
                        color: PrimalColors.bgSurface,
                        borderRadius:
                            BorderRadius.circular(PrimalRadius.full),
                        border: Border.all(color: PrimalColors.border),
                      ),
                      child: Text(
                        s,
                        style: PrimalTextStyles.labelMd.copyWith(
                          color: PrimalColors.textSecondary,
                        ),
                      ),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _EmptyQuery extends StatelessWidget {
  const _EmptyQuery();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🔍', style: TextStyle(fontSize: 48)),
          const SizedBox(height: PrimalSpacing.md),
          Text('Tippe um zu suchen', style: PrimalTextStyles.bodyMd),
        ],
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PrimalSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🌿', style: TextStyle(fontSize: 56)),
            const SizedBox(height: PrimalSpacing.md),
            Text(
              'Nichts gefunden für „$query"',
              style: PrimalTextStyles.h3,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: PrimalSpacing.sm),
            Text(
              'Versuche andere Begriffe oder erweitere den Suchradius in den Filtern.',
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
