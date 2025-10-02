import 'dart:convert';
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
      throw Exception('NEWS_API_KEY is not set in the .env file');
    }

    var queryParameters = {
      'country': country,
      'apiKey': AppConfig.newsApiKey!,
      'pageSize': pageSize.toString(),
      'page': page.toString(),
    };

    if (category != null) {
      queryParameters['category'] = category;
    }

    try {
      final uri = Uri.https(
        AppConfig.newsApiBaseUrl!,
        '/v2/top-headlines',
        queryParameters,
      );
      final response = await http.get(uri);
      
      if (response.statusCode != 200) {
        throw Exception('Failed to load top headlines');
      }

      return NewsResponse.fromJson(json.decode(response.body));
    } catch (e) {
      rethrow;
    }
  }
}
