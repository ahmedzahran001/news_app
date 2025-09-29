import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_me/classes/article_model.dart';
// import 'package:news_me/classes/article_model.dart';
import 'package:news_me/services/news_request.dart';
import 'package:news_me/widgets/news_list_view.dart';

class NewsListViewBuilder extends StatefulWidget {
  const NewsListViewBuilder({
    super.key,
    required this.category,
  });
  final String category;

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
// class NewsListViewBuilder extends StatelessWidget {

  // List<ArticleModel> articles = [];

  // bool isLoading = true;
  var future;
  @override
  void initState() {
    super.initState();
    future = NewsRequest(Dio()).getTopHeadLines(category: widget.category);
  }

  // Future<void> getGeneralNews() async {
  //   articles = await NewsRequest(Dio()).getNews();
  //   isLoading = false;
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return NewsListView(
              articles: snapshot.data!,
            );
          } else if (snapshot.hasError) {
            return const SliverToBoxAdapter(
              child: Center(
                heightFactor: 12,
                child: Text(
                  'oops there was an ERROR',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          } else {
            return const SliverToBoxAdapter(
              child: Center(
                heightFactor: 15,
                child: CircularProgressIndicator(),
              ),
            );
          }
        });

    //   return isLoading
    //       ? const SliverToBoxAdapter(
    //           child: Center(
    //             heightFactor: 15,
    //             child: CircularProgressIndicator(),
    //           ),
    //         )
    //       : articles.isEmpty
    //           ? const SliverToBoxAdapter(
    //               child: Center(
    //                 heightFactor: 12,
    //                 child: Text(
    //                   'oops there was an ERROR',
    //                   style: TextStyle(
    //                     fontSize: 30,
    //                     fontWeight: FontWeight.bold,
    //                   ),
    //                 ),
    //               ),
    //             )
    //           : NewsListView(
    //               articles: articles,
    //             );
    // }
  }
}
