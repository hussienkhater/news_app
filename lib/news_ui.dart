import 'package:flutter/material.dart';
import 'package:news_app/api_manager.dart';

class NewsUi extends StatelessWidget {
  const NewsUi({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiManager.getSources(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          ;
          if (snapshot.hasError) {
            return Text("Something went wrong");
          }
          var sources = snapshot.data?.sources ?? [];

          return DefaultTabController(
            length: sources.length,
            child: TabBar(
              isScrollable: true,
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              tabs: sources
                  .map((e) => Tab(
                text: e.name,
              ))
                  .toList(),
            ),
          );
        });
  }
}
