
import 'dart:convert';

import 'package:flutter_application_1/modal/Bai11news_article.dart';
import 'package:http/http.dart' as http;

class NewsService {
  static const String _apiKey = 'e1e512d015574339ab0db893e77fde81'; 
  
  static const String _baseUrl = 'https://newsapi.org/v2/top-headlines';
  
 
  static const String _query = '?country=us&category=technology&pageSize=20';

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse('$_baseUrl$_query&apiKey=$_apiKey'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      if (data['status'] == 'ok') {
        List<dynamic> articlesJson = data['articles'];
        return articlesJson
            .map((json) => Article.fromJson(json))
            .where((article) => article.url.isNotEmpty && article.title.isNotEmpty) 
            .toList();
      } else {
        throw Exception('API status is not OK: ${data['message']}');
      }
    } else {
      throw Exception('Failed to load articles (Status Code: ${response.statusCode})');
    }
  }
}