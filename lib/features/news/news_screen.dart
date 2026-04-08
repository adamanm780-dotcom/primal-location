import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../data/models/news_item.dart';
import '../../providers/news_provider.dart';

class NewsScreen extends ConsumerWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsAsync = ref.watch(latestNewsProvider);

    return Scaffold(
      backgroundColor: PrimalColors.bgBase,
      appBar: AppBar(
        title: const Text('News'),
        centerTitle: false,
      ),
      body: newsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (news) {
          if (news.isEmpty) {
            return const Center(
              child: Text('Keine News verfügbar.'),
            );
          }

          final highlights = news.where((n) => n.isHighlight).toList();
          final regular = news.where((n) => !n.isHighlight).toList();

          return CustomScrollView(
            slivers: [
              // Highlights
              if (highlights.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      PrimalSpacing.md,
                      PrimalSpacing.lg,
                      PrimalSpacing.md,
                      PrimalSpacing.sm,
                    ),
                    child: Text(
                      'AKTUELL',
                      style: PrimalTextStyles.overline,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 200,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: PrimalSpacing.md),
                      itemCount: highlights.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: PrimalSpacing.sm),
                      itemBuilder: (_, i) =>
                          _HighlightCard(news: highlights[i]),
                    ),
                  ),
                ),
              ],

              // Regular news
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    PrimalSpacing.md,
                    PrimalSpacing.xl,
                    PrimalSpacing.md,
                    PrimalSpacing.sm,
                  ),
                  child: Text('NEUIGKEITEN', style: PrimalTextStyles.overline),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => _NewsListTile(news: regular[i]),
                  childCount: regular.length,
                ),
              ),
              const SliverPadding(
                padding: EdgeInsets.only(bottom: PrimalSpacing.xxxl),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({required this.news});
  final NewsItem news;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/news/${news.id}'),
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: PrimalColors.primary,
          borderRadius: PrimalRadius.cardRadius,
        ),
        padding: const EdgeInsets.all(PrimalSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (news.category != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(PrimalRadius.full),
                ),
                child: Text(
                  news.category!.label.toUpperCase(),
                  style: PrimalTextStyles.labelSm.copyWith(
                    color: Colors.white,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            const Spacer(),
            Text(
              news.title,
              style: PrimalTextStyles.h3.copyWith(color: Colors.white),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: PrimalSpacing.xs),
            Text(
              news.publishedFormatted,
              style: PrimalTextStyles.caption.copyWith(
                color: Colors.white.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsListTile extends StatelessWidget {
  const _NewsListTile({required this.news});
  final NewsItem news;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/news/${news.id}'),
      child: Container(
        margin: const EdgeInsets.fromLTRB(
          PrimalSpacing.md,
          0,
          PrimalSpacing.md,
          PrimalSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: PrimalColors.bgSurface,
          borderRadius: PrimalRadius.cardRadius,
          border: Border.all(color: PrimalColors.border),
        ),
        padding: const EdgeInsets.all(PrimalSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (news.category != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        news.category!.label.toUpperCase(),
                        style: PrimalTextStyles.overline,
                      ),
                    ),
                  Text(
                    news.title,
                    style: PrimalTextStyles.h3,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: PrimalSpacing.xxs),
                  Text(
                    news.summary,
                    style: PrimalTextStyles.bodySm,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: PrimalSpacing.xs),
                  Text(
                    news.publishedFormatted,
                    style: PrimalTextStyles.caption,
                  ),
                ],
              ),
            ),
            if (news.locationName != null) ...[
              const SizedBox(width: PrimalSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: PrimalColors.primaryMuted,
                  borderRadius: BorderRadius.circular(PrimalRadius.xs),
                ),
                child: const Icon(
                  Icons.place_outlined,
                  size: 16,
                  color: PrimalColors.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
