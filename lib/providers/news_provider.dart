import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/news_item.dart';
import '../data/repositories/news_repository.dart';

final newsRepositoryProvider = Provider<NewsRepository>((ref) {
  return NewsRepository(useMockData: true);
});

final latestNewsProvider = FutureProvider.autoDispose<List<NewsItem>>((ref) {
  final repo = ref.watch(newsRepositoryProvider);
  return repo.getLatestNews();
});

final newsDetailProvider =
    FutureProvider.autoDispose.family<NewsItem?, String>((ref, id) {
  final repo = ref.watch(newsRepositoryProvider);
  return repo.getNewsById(id);
});

final locationNewsProvider =
    FutureProvider.autoDispose.family<List<NewsItem>, String>((ref, locationId) {
  final repo = ref.watch(newsRepositoryProvider);
  return repo.getNewsForLocation(locationId);
});
