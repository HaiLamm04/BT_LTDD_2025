// lib/services/news_service.dart
import 'package:dio/dio.dart';
import '../models/news_model.dart';

class NewsService {
  static const String _baseUrl = 'https://newsapi.org/v2';
  static const String _apiKey =
      'e39bc88b6dab462f9a0269831f21ffd7'; // Thay bằng API Key của bạn
  final Dio _dio = Dio();

  NewsService() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    _dio.interceptors.add(LogInterceptor(responseBody: true));
  }

  // Lấy tin tức mới nhất
  Future<List<NewsArticle>> getTopHeadlines({
    String country = 'us',
    String category = 'general',
    int pageSize = 20,
  }) async {
    try {
      final response = await _dio.get(
        '/top-headlines',
        queryParameters: {
          'country': country,
          'category': category,
          'pageSize': pageSize,
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final newsResponse = NewsResponse.fromJson(response.data);
        return newsResponse.articles;
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error: ${e.message}');
    }
  }

  // Tìm kiếm tin tức
  Future<List<NewsArticle>> searchNews(String query) async {
    try {
      final response = await _dio.get(
        '/everything',
        queryParameters: {
          'q': query,
          'pageSize': 20,
          'apiKey': _apiKey,
          'sortBy': 'publishedAt',
        },
      );

      if (response.statusCode == 200) {
        final newsResponse = NewsResponse.fromJson(response.data);
        return newsResponse.articles;
      } else {
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Error: ${e.message}');
    }
  }
}
