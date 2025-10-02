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
  bool _isLoadingMore = false;
  bool _hasMoreData = true;
  int _currentPage = 1;
  static const int _pageSize = 10;

  NewsState get state => _state;
  List<Article> get articles => _articles;
  String? get errorMessage => _errorMessage;
  bool get canRetry => _canRetry;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMoreData => _hasMoreData;

  Future<void> fetchTopHeadlines() async {
    _setState(NewsState.loading);
    _canRetry = false;
    _currentPage = 1;
    _hasMoreData = true;
    try {
      final articles = await _newsRepository.getTopHeadlines(
        page: _currentPage,
        pageSize: _pageSize,
      );
      _articles.clear();
      _articles.addAll(articles);
      _errorMessage = null;
      _hasMoreData = articles.length == _pageSize;
      _setState(NewsState.loaded);
    } catch (e) {
      _errorMessage = ErrorMessage.formatErrorMessage(e.toString());
      _canRetry = true;
      _setState(NewsState.error);
    }
  }

  Future<void> loadMoreArticles() async {
    if (_isLoadingMore || !_hasMoreData || _state == NewsState.loading) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      _currentPage++;
      final newArticles = await _newsRepository.getTopHeadlines(
        page: _currentPage,
        pageSize: _pageSize,
      );

      _articles.addAll(newArticles);
      _hasMoreData = newArticles.length == _pageSize;
    } catch (e) {
      _currentPage--;
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> refreshNews() async {
    _currentPage = 1;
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
