import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsServece {
  Future<List<ArticleModel>> getArticles() async {
    try {
      final today = DateTime.now();
      final weekAgo = today.subtract(Duration(days: 7));

      final response = await Dio().get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          "q": "tesla",
          "from": weekAgo.toIso8601String(),
          "sortBy": "publishedAt",
          "apiKey": "c968215a526f4d8f9755c8b0be3d6a62",
        },
      );

      Map<String, dynamic> jsondata = response.data;

      // لو الـ API رجع Error
      if (jsondata['status'] != "ok") {
        print("❌ API Error: ${jsondata['message']}");
        return [];
      }

      List<dynamic> articlesformApi = jsondata['articles'];
      List<ArticleModel> articlemodels = [];

      for (var article in articlesformApi) {
        ArticleModel articleModel = ArticleModel(
          image:
              article['urlToImage'] ??
              "https://thumb.ac-illust.com/b1/b170870007dfa419295d949814474ab2_w.jpeg",
          title: article['title'] ?? "No Title",
          description: article['description'] ?? "No Description",
          content: article['content'] ?? "No Content",
          publishat: article['publishedAt'] ?? "No Publish at",
          author: article['author'] ?? "No Author",
        );
        articlemodels.add(articleModel);
      }

      return articlemodels;
    } catch (e) {
      print("⚠️ Error while fetching articles: $e");
      return [];
    }
  }
}
