import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/text_styles.dart';
import '../../core/theme/tokens.dart';
import '../../data/models/news_item.dart';
import '../../providers/news_provider.dart';

class NewsDetailScreen extends ConsumerWidget {
  const NewsDetailScreen({super.key, required this.newsId});
  final String newsId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsAsync = ref.watch(newsDetailProvider(newsId));

    return newsAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) =>
          const Scaffold(body: Center(child: Text('Fehler beim Laden.'))),
      data: (news) {
        if (news == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: Text('Nicht gefunden.')),
          );
        }

        return Scaffold(
          backgroundColor: PrimalColors.bgBase,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: PrimalColors.bgBase,
                foregroundColor: PrimalColors.textPrimary,
                title: news.category != null
                    ? Text(
                        news.category!.label,
                        style: PrimalTextStyles.labelMd,
                      )
                    : null,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(PrimalSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category
                      if (news.category != null) ...[
                        Text(
                          news.category!.label.toUpperCase(),
                          style: PrimalTextStyles.overline,
                        ),
                        const SizedBox(height: PrimalSpacing.sm),
                      ],

                      // Title
                      Text(news.title, style: PrimalTextStyles.displayMd),
                      const SizedBox(height: PrimalSpacing.md),

                      // Meta
                      Row(
                        children: [
                          Text(
                            news.publishedFormatted,
                            style: PrimalTextStyles.caption,
                          ),
                          if (news.sourceName != null) ...[
                            Text(
                              ' · ${news.sourceName}',
                              style: PrimalTextStyles.caption,
                            ),
                          ],
                        ],
                      ),

                      const SizedBox(height: PrimalSpacing.xl),
                      const Divider(color: PrimalColors.divider),
                      const SizedBox(height: PrimalSpacing.xl),

                      // Body
                      Text(
                        news.body ?? news.summary,
                        style: PrimalTextStyles.bodyLg,
                      ),

                      // Linked location
                      if (news.locationName != null) ...[
                        const SizedBox(height: PrimalSpacing.xl),
                        GestureDetector(
                          onTap: () =>
                              context.push('/location/${news.locationId}'),
                          child: Container(
                            padding: const EdgeInsets.all(PrimalSpacing.md),
                            decoration: BoxDecoration(
                              color: PrimalColors.primaryMuted,
                              borderRadius: PrimalRadius.cardRadius,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.place_outlined,
                                  color: PrimalColors.primary,
                                ),
                                const SizedBox(width: PrimalSpacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Verknüpfter Ort',
                                        style: PrimalTextStyles.caption,
                                      ),
                                      Text(
                                        news.locationName!,
                                        style: PrimalTextStyles.labelLg
                                            .copyWith(
                                                color: PrimalColors.primary),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: PrimalColors.primary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],

                      // Source link
                      if (news.sourceUrl != null) ...[
                        const SizedBox(height: PrimalSpacing.xl),
                        TextButton.icon(
                          onPressed: () =>
                              launchUrl(Uri.parse(news.sourceUrl!)),
                          icon: const Icon(Icons.open_in_new, size: 16),
                          label: Text(
                            'Originalquelle: ${news.sourceName ?? news.sourceUrl}',
                            style: PrimalTextStyles.labelMd.copyWith(
                              color: PrimalColors.primary,
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: PrimalSpacing.xxxl),
                    ],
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
