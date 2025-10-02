import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:news_app/models/news_model.dart';
import '../config/config.dart';

class ApiClient {
  static const int _maxRetries = 3;
  static const Duration _retryDelay = Duration(seconds: 2);

  Future<NewsResponse> getTopHeadlines({
    String country = 'us',
    String? category,
    int pageSize = 20,
    int page = 1,
  }) async {
    if (AppConfig.newsApiKey == null) {
      throw Exception('API key not configured');
    }

    final queryParameters = {
      'country': country,
      'apiKey': AppConfig.newsApiKey!,
      'pageSize': pageSize.toString(),
      'page': page.toString(),
    };

    if (category != null) {
      queryParameters['category'] = category;
    }

    return await _retryRequest(() => _makeRequest(queryParameters));
  }

  Future<NewsResponse> _retryRequest(
    Future<NewsResponse> Function() request,
  ) async {
    for (int attempt = 1; attempt <= _maxRetries; attempt++) {
      try {
        return await request();
      } on SocketException {
        if (attempt == _maxRetries) throw Exception('No internet connection');
        await Future.delayed(_retryDelay * attempt);
      } on HttpException catch (e) {
        if (attempt == _maxRetries) rethrow;
        if (e.message.contains('429') || e.message.contains('500')) {
          await Future.delayed(_retryDelay * attempt);
        } else {
          rethrow;
        }
      } catch (e) {
        if (attempt == _maxRetries) rethrow;
        await Future.delayed(_retryDelay);
      }
    }
    throw Exception('Max retries exceeded');
  }

  Future<NewsResponse> _makeRequest(Map<String, String> queryParameters) async {
    final uri = Uri.https(
      AppConfig.newsApiBaseUrl!,
      '/v2/top-headlines',
      queryParameters,
    );

    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode == 429) {
      throw HttpException('Rate limit exceeded');
    }
    if (response.statusCode >= 500) {
      throw HttpException('Server error: ${response.statusCode}');
    }
    if (response.statusCode != 200) {
      throw HttpException('Request failed: ${response.statusCode}');
    }

    try {
      return NewsResponse.fromJson(json.decode(response.body));
    } on FormatException {
      throw Exception('Invalid response format');
    }
  }
}
