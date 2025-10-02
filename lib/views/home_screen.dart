import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/repositories/news_repository.dart';
import 'package:news_app/viewmodels/news_view_model.dart';
import 'package:news_app/widgets/loading_widget.dart';
import 'package:news_app/widgets/news_card.dart';
import 'package:news_app/views/news_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late NewsViewModel _viewModel;


  @override
  void initState() {
    super.initState();

    _viewModel = NewsViewModel(NewsRepository());
    _viewModel.fetchTopHeadlines();
  }

  Future<void> _onRefresh() async {
    await _viewModel.refreshNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, child) {
          switch (_viewModel.state) {
            case NewsState.loading:
              return LoadingWidget();
            case NewsState.error:
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red[300],
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        _viewModel.errorMessage ?? 'Something went wrong',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (_viewModel.canRetry)
                      ElevatedButton.icon(
                        onPressed: _viewModel.retry,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                      ),
                  ],
                ),
              );
            case NewsState.loaded:
            case NewsState.initial:
              return _buildNewsList();
          }
        },
      ),
    );
  }


Widget _buildNewsList() {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: Colors.blue,
      child: ListView.builder(
        // controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: _viewModel.articles.length,
        itemBuilder: (context, index) {
          final article = _viewModel.articles[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: NewsCard(
              article: article,
              onTap: () => _navigateToDetail(article),
            ),
          );
        },
      ),
    );
  }

  void _navigateToDetail(Article article) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NewsDetailScreen(article: article),
      ),
    );
  }
}