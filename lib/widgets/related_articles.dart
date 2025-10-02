import 'dart:math';
import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/viewmodels/news_view_model.dart';
import 'package:news_app/utils/navigation_helper.dart';


class RelatedArticles extends StatelessWidget {
  final NewsViewModel viewModel;

  const RelatedArticles({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Related Articles',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ListenableBuilder(
            listenable: viewModel,
            builder: (context, child) {
              if (viewModel.state == NewsState.loading) {
                return const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              
              if (viewModel.state == NewsState.error) {
                return const SizedBox(
                  height: 200,
                  child: Center(
                    child: Text('Failed to load related articles'),
                  ),
                );
              }

              if (viewModel.articles.isEmpty) {
                return const SizedBox.shrink();
              }
              
              final randomIndex = Random().nextInt(viewModel.articles.length);
              final relatedArticle = viewModel.articles[randomIndex];
              
              return _buildRelatedCard(context, relatedArticle);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedCard(BuildContext context, Article article) {
    return InkWell(
      onTap: () => NavigationHelper.navigateToDetail(context, article),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(24),
                ),
                child: Container(
                  width: double.infinity,
                  alignment: Alignment.topCenter,
                  height: 160,
                  color: Colors.grey[300],
                  child: article.urlToImage != null
                      ? Stack(
                          children: [
                            Positioned.fill(
                              child: Image.network(
                                article.urlToImage!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Center(
                                      child: Icon(Icons.image, size: 40),
                                    ),
                              ),
                            ),
                          ],
                        )
                      : const Center(
                          child: Icon(Icons.image, size: 40),
                        ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                article.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}