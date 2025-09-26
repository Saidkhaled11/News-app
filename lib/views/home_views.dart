import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/serveces/news_servece.dart';
import 'package:news_app/widgets/article_card.dart';

class HomeViews extends StatefulWidget {
  const HomeViews({super.key});

  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  List<ArticleModel> articles = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "News App",
          style: TextStyle(
            color: Colors.black,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: NewsServece().getArticles(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(backgroundColor: Colors.black),
            );
          } else if (snapshot.hasData) {
            articles = snapshot.data!;
            return ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, i) {
                return ArticleCard(article: articles[i]);
              },
            );
          } else {
            return Center(child: Text("No Data Founded"));
          }
        },
      ),
    );
  }
}
