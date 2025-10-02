import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:news_app/models/news_model.dart';
import '../config/config.dart';

class ApiClient {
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

    final uri = Uri.https(
      AppConfig.newsApiBaseUrl!,
      '/v2/top-headlines',
      queryParameters,
    );

    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw HttpException('HTTP ${response.statusCode}');
    }

    return NewsResponse.fromJson(json.decode(response.body));
  }
}
