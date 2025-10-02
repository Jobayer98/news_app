import 'dart:io';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/services/api_client.dart';

class NewsRepository {
  final ApiClient _apiClient;
  static const int _maxRetries = 3;
  static const Duration _retryDelay = Duration(seconds: 2);

  NewsRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<List<Article>> getTopHeadlines({
    String? country,
    String? category,
    int? pageSize,
    int? page,
  }) async {
    return await _retryRequest(() => _fetchArticles(
      country: country ?? 'us',
      category: category,
      pageSize: pageSize ?? 20,
      page: page ?? 1,
    ));
  }

  Future<List<Article>> _fetchArticles({
    required String country,
    String? category,
    required int pageSize,
    required int page,
  }) async {
    final response = await _apiClient.getTopHeadlines(
      country: country,
      category: category,
      pageSize: pageSize,
      page: page,
    );

    if (response.status.toLowerCase() == 'ok') {
      return response.articles;
    } else {
      throw Exception('API returned error: ${response.status}');
    }
  }

  Future<List<Article>> _retryRequest(
    Future<List<Article>> Function() request,
  ) async {
    for (int attempt = 1; attempt <= _maxRetries; attempt++) {
      try {
        return await request();
      } on SocketException {
        if (attempt == _maxRetries) throw Exception('No internet connection');
        await Future.delayed(_retryDelay * attempt);
      } on HttpException catch (e) {
        if (attempt == _maxRetries) {
          if (e.message.contains('429')) {
            throw Exception('Rate limit exceeded');
          } else if (e.message.contains('500')) {
            throw Exception('Server error');
          } else {
            throw Exception('Request failed');
          }
        }
        if (e.message.contains('429') || e.message.contains('500')) {
          await Future.delayed(_retryDelay * attempt);
        } else {
          rethrow;
        }
      } on FormatException {
        throw Exception('Invalid response format');
      } catch (e) {
        if (attempt == _maxRetries) rethrow;
        await Future.delayed(_retryDelay);
      }
    }
    throw Exception('Max retries exceeded');
  }
}
