import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widgets/detail_header.dart';
import 'package:news_app/widgets/detail_content.dart';
import 'package:news_app/widgets/related_articles.dart';
import 'package:news_app/viewmodels/news_view_model.dart';
import 'package:news_app/repositories/news_repository.dart';

class NewsDetailScreen extends StatefulWidget {
  final Article article;

  const NewsDetailScreen({
    super.key,
    required this.article,
  });

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  late NewsViewModel _relatedViewModel;

  @override
  void initState() {
    super.initState();
    _relatedViewModel = NewsViewModel(NewsRepository());
    _relatedViewModel.fetchTopHeadlines();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          DetailHeader(article: widget.article),
          SliverToBoxAdapter(
            child: Column(
              children: [
                DetailContent(article: widget.article),
                const SizedBox(height: 24),
                RelatedArticles(viewModel: _relatedViewModel),
              ],
            ),
          ),
        ],
      ),
    );
  }
}