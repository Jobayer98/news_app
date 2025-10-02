
import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/repositories/news_repository.dart';
import 'package:news_app/utils/error_message.dart';

enum NewsState { initial, loading, loaded, error }

class NewsViewModel extends ChangeNotifier {
  final NewsRepository _newsRepository;

  NewsViewModel(this._newsRepository);

  NewsState _state = NewsState.initial;
  final List<Article> _articles = [];
  String? _errorMessage;
  bool _canRetry = false;

  NewsState get state => _state;
  List<Article> get articles => _articles;
  String? get errorMessage => _errorMessage;
  bool get canRetry => _canRetry;

  Future<void> fetchTopHeadlines() async {
    _setState(NewsState.loading);
    _canRetry = false;
    try {
      final articles = await _newsRepository.getTopHeadlines();
      _articles.clear();
      _articles.addAll(articles);
      _errorMessage = null;
      _setState(NewsState.loaded);
    } catch (e) {
      _errorMessage = ErrorMessage.formatErrorMessage(e.toString());
      _canRetry = true;
      _setState(NewsState.error);
    }
  }

  Future<void> refreshNews() async {
    await fetchTopHeadlines();
  }

  Future<void> retry() async {
    if (_canRetry) {
      await fetchTopHeadlines();
    }
  }

  

  void _setState(NewsState newState) {
    _state = newState;
    notifyListeners();
  }
}
