import 'package:supabase_flutter/supabase_flutter.dart';

import '../mock/mock_news.dart';
import '../models/news_item.dart';

class NewsRepository {
  NewsRepository({
    SupabaseClient? client,
    this.useMockData = true,
  }) : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  final bool useMockData;

  Future<List<NewsItem>> getLatestNews({int limit = 20}) async {
    if (useMockData) {
      final sorted = List<NewsItem>.from(mockNews)
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      return sorted.take(limit).toList();
    }

    try {
      final result = await _client
          .from('news_items')
          .select()
          .eq('is_published', true)
          .order('published_at', ascending: false)
          .limit(limit) as List<dynamic>;

      return result
          .map((json) => NewsItem.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw NewsRepositoryException(e.message);
    }
  }

  Future<NewsItem?> getNewsById(String id) async {
    if (useMockData) {
      try {
        return mockNews.firstWhere((n) => n.id == id);
      } catch (_) {
        return null;
      }
    }

    try {
      final result = await _client
          .from('news_items')
          .select()
          .eq('id', id)
          .single();
      return NewsItem.fromJson(result);
    } on PostgrestException catch (e) {
      if (e.code == 'PGRST116') return null;
      throw NewsRepositoryException(e.message);
    }
  }

  Future<List<NewsItem>> getNewsForLocation(String locationId) async {
    if (useMockData) {
      return mockNews.where((n) => n.locationId == locationId).toList();
    }

    try {
      final result = await _client
          .from('news_items')
          .select()
          .eq('location_id', locationId)
          .eq('is_published', true)
          .order('published_at', ascending: false)
          .limit(5) as List<dynamic>;

      return result
          .map((json) => NewsItem.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw NewsRepositoryException(e.message);
    }
  }
}

class NewsRepositoryException implements Exception {
  NewsRepositoryException(this.message);
  final String message;
  @override
  String toString() => 'NewsRepositoryException: $message';
}
