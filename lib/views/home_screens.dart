import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/viewmodels/news_view_model.dart';
import 'package:news_app/widgets/news_card.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  late NewsViewModel _viewModel;


  @override
  void initState() {
    super.initState();
    // _fetchInitialArticles();
    _viewModel = NewsViewModel();
    _viewModel.fetchTopHeadlines();
  }

  Future<void> _onRefresh() async {
    // Simulate a network call or data refresh
    await Future.delayed(const Duration(seconds: 2));
    // You can add your data fetching logic here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
        centerTitle: true,
        elevation: 0,
      ),
      body: _buildNewsList(),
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
              // onTap: () => _navigateToDetail(article),
            ),
          );
        },
      ),
    );
  }
}