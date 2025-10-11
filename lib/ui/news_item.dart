import 'package:flutter/material.dart';
import 'package:news_app/models/news_data_responses.dart';

class NewsItem extends StatelessWidget {
  NewsItem({required this.articles, super.key});
  Articles articles;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(articles.urlToImage ?? "")),
        Text(
          articles.source?.name ?? "",
          style: TextStyle(fontSize: 14, color: Colors.black),
        ),
        Text(
          articles.title ?? "",
          style: TextStyle(fontSize: 18, color: Colors.black),
        ),
        Text(
          articles.description ?? "",
          maxLines: 3,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
        Text(
          articles.publishedAt ?? "",
          textAlign: TextAlign.end,
          style: TextStyle(fontSize: 14, color: Colors.black),
        ),
      ],
    );
  }
}
