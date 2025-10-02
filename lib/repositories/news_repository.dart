import 'dart:io';

import 'package:news_app/models/news_model.dart';
import 'package:news_app/services/api_client.dart';


class NewsRepository {
  final ApiClient _apiClient;

  NewsRepository({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<List<Article>> getTopHeadlines({
    String? country,
    String? category,
    int? pageSize,
    int? page,
  }) async {
    try {
      NewsResponse response = await _apiClient.getTopHeadlines(
        country: country ?? 'us',
        category: category,
        pageSize: pageSize ?? 20,
        page: page ?? 1,
      );

      if (response.status.toLowerCase() == 'ok') {
        return response.articles;
      } else {
        throw Exception('Failed to load top headlines: ${response.status}');
      }
    } on SocketException {
      throw Exception('No Internet connection');
    } on FormatException {
      throw Exception('Bad response format');
    } catch (e) {
      throw Exception('Unknown error: $e');
    }
  }
}
