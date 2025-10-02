import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:news_app/utils/url_launcher.dart';

class DetailContent extends StatelessWidget {
  final Article article;

  const DetailContent({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            article.source.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (article.author != null) ...[
            Text(
              article.author!,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (article.content != null) ...[
            Text(
              _getCleanContent(article.content!),
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () => UrlLauncher.launchUrl(context, article.url),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Read more',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _getCleanContent(String content) {
    // Remove common suffixes like "[+1234 chars]"
    return content.replaceAll(RegExp(r'\[\+\d+\s+chars\]'), '').trim();
  }
}