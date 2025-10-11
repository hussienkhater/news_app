import 'package:flutter/material.dart';
import 'package:news_app/models/sources_responses.dart';
import 'package:news_app/ui/tab_item.dart';
import 'package:news_app/utils/api_manager.dart';
import 'package:news_app/ui/news_item.dart';


class NewsUi extends StatefulWidget {
  NewsUi({super.key});

  @override
  State<NewsUi> createState() => _NewsUiState();
}

class _NewsUiState extends State<NewsUi> {
  int selectedTabIndex = 0;
  List<Sources> sources = [];

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiManager.getSources(),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text("Something went wrong"));
        }

        sources = snapshot.data?.sources ?? [];

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: DefaultTabController(
            length: sources.length,
            child: Column(
              children: [
                TabBar(
                  isScrollable: true,
                  indicatorColor: Colors.transparent,
                  dividerColor: Colors.transparent,
                  onTap: (value) {
                    selectedTabIndex = value;
                    setState(() {});
                  },
                  tabs: sources
                      .map(
                        (e) => TabItem(
                          source: e,
                          isSelected: sources.elementAt(selectedTabIndex) == e,
                        ),
                      )
                      .toList(),
                ),
                Expanded(
                  child: TabBarView(
                    children: sources.map((source) {
                      return FutureBuilder(
                        future: ApiManager.getNewsSources(source.id ?? ""),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }

                          if (snapshot.hasError) {
                            return const Center(
                                child: Text("Error loading news"));
                          }

                          var articles = snapshot.data?.articles ?? [];

                          if (articles.isEmpty) {
                            return const Center(child: Text("No articles found"));
                          }
                          return ListView.builder(
                            itemCount: articles.length,
                            itemBuilder: (context, index) {
                              var article = articles[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                child: NewsItem(
                                  articles: articles[index],
                                  ),
                              );
                            },
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
