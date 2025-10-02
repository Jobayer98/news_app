import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/widgets/detail_header.dart';
import 'package:news_app/widgets/detail_content.dart';
import 'package:news_app/widgets/related_articles.dart';

class NewsDetailScreen extends StatelessWidget {
  final Article article;

  const NewsDetailScreen({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          DetailHeader(article: article),
          SliverToBoxAdapter(
            child: Column(
              children: [
                DetailContent(article: article),
                const SizedBox(height: 24),
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}