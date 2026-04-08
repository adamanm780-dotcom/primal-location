class NewsItem {
  const NewsItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.publishedAt,
    this.body,
    this.imageUrl,
    this.sourceUrl,
    this.sourceName,
    this.category,
    this.locationId,
    this.locationName,
    this.tags = const [],
    this.isHighlight = false,
  });

  final String id;
  final String title;
  final String summary;
  final DateTime publishedAt;
  final String? body;
  final String? imageUrl;
  final String? sourceUrl;
  final String? sourceName;
  final NewsCategory? category;

  /// If this news item is linked to a specific location
  final String? locationId;
  final String? locationName;

  final List<String> tags;
  final bool isHighlight;

  String get publishedFormatted {
    final now = DateTime.now();
    final diff = now.difference(publishedAt);
    if (diff.inMinutes < 60) return 'vor ${diff.inMinutes} Min.';
    if (diff.inHours < 24) return 'vor ${diff.inHours} Std.';
    if (diff.inDays == 1) return 'gestern';
    if (diff.inDays < 7) return 'vor ${diff.inDays} Tagen';
    return '${publishedAt.day}.${publishedAt.month}.${publishedAt.year}';
  }

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      publishedAt: DateTime.parse(json['published_at'] as String),
      body: json['body'] as String?,
      imageUrl: json['image_url'] as String?,
      sourceUrl: json['source_url'] as String?,
      sourceName: json['source_name'] as String?,
      category: json['category'] != null
          ? NewsCategoryX.fromString(json['category'] as String)
          : null,
      locationId: json['location_id'] as String?,
      locationName: json['location_name'] as String?,
      tags: (json['tags'] as List<dynamic>? ?? [])
          .map((e) => e as String)
          .toList(),
      isHighlight: json['is_highlight'] as bool? ?? false,
    );
  }
}

enum NewsCategory {
  neuerOrt,
  sortimentUpdate,
  saisonales,
  allgemein,
  rohmilch,
  wildfleisch,
  markt,
}

extension NewsCategoryX on NewsCategory {
  String get label {
    switch (this) {
      case NewsCategory.neuerOrt:
        return 'Neuer Ort';
      case NewsCategory.sortimentUpdate:
        return 'Sortiment';
      case NewsCategory.saisonales:
        return 'Saisonal';
      case NewsCategory.allgemein:
        return 'Allgemein';
      case NewsCategory.rohmilch:
        return 'Rohmilch';
      case NewsCategory.wildfleisch:
        return 'Wildfleisch';
      case NewsCategory.markt:
        return 'Märkte';
    }
  }

  static NewsCategory fromString(String value) {
    return NewsCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => NewsCategory.allgemein,
    );
  }
}
