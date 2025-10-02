
import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';

class NewsViewModel extends ChangeNotifier {

  final List<Article> _articles = [
    Article(
      source: Source(id: '1', name: 'Example Source'),
      author: 'John Doe',
      title: 'Example Article Title',
      description: 'This is an example article description.',
      url: 'https://example.com/article',
      urlToImage: 'https://example.com/image.jpg',
      publishedAt: DateTime.now().toIso8601String(),
      content: 'This is the content of the example article.',
    )
  ];
  List<Article> get articles => _articles;
  

  Future<List<Article>> fetchTopHeadlines() async {
    // Implement fetching logic here
    return _articles;
  }
}

  void refreshNews() {
    // Implement refresh logic here
    // notifyListeners();
  }