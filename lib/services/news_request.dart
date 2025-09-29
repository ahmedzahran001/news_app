import 'package:dio/dio.dart';
import 'package:news_me/classes/article_model.dart';

class NewsRequest {
  final Dio dio;

  NewsRequest(this.dio);

  Future<List<ArticleModel>> getTopHeadLines({required String category}) async {
    try {
      final response = await dio.get(
          'https://newsapi.org/v2/top-headlines?country=us&apiKey=bb82583a37cc49b0940d334ac2676038&category=$category');

      Map<String, dynamic> jsonData = response.data;

      List<dynamic> articles = jsonData['articles'];

      List<ArticleModel> articlesList = [];

      for (var article in articles) {
        ArticleModel articleModel = ArticleModel.fromJson(article);
        articlesList.add(articleModel);
      }
      return articlesList;
    } catch (e) {
      return [];
    }
  }
}
