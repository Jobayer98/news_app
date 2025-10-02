import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_app/viewmodels/news_view_model.dart';
import 'package:news_app/widgets/loading_widget.dart';
import 'package:news_app/widgets/news_card.dart';
import 'package:news_app/utils/navigation_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsViewModel>().fetchTopHeadlines();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<NewsViewModel>().loadMoreArticles();
    }
  }

  Future<void> _onRefresh() async {
    await context.read<NewsViewModel>().refreshNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<NewsViewModel>(
        builder: (context, viewModel, child) {
          switch (viewModel.state) {
            case NewsState.loading:
              return LoadingWidget();
            case NewsState.error:
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        viewModel.errorMessage ?? 'Something went wrong',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (viewModel.canRetry)
                      ElevatedButton.icon(
                        onPressed: viewModel.retry,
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
    return Consumer<NewsViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.articles.isEmpty) {
          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.article_outlined,
                        size: 64,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No articles available',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Pull to refresh',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _onRefresh,
          color: Colors.blue,
          child: ListView.builder(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount:
                viewModel.articles.length + (viewModel.isLoadingMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == viewModel.articles.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final article = viewModel.articles[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: NewsCard(
                  article: article,
                  onTap: () => NavigationHelper.navigateToDetail(context, article),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
