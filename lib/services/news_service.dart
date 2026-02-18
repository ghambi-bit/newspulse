import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsService {
  static const String apiKey = '73c69498d892457699e78e3a9c27ff46';
  static const String baseUrl = 'https://newsapi.org/v2';

  Future<List<Article>> fetchTopHeadlines({String? category, String? country = 'us'}) async {
    try {
      final url = '$baseUrl/top-headlines?country=$country${category != null ? '&category=$category' : ''}&apiKey=$apiKey';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['articles'] as List).map((json) => Article.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching news: $e');
      return [];
    }
  }

  Future<List<Article>> searchNews(String query) async {
    try {
      final url = '$baseUrl/everything?q=$query&sortBy=publishedAt&apiKey=$apiKey';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['articles'] as List).map((json) => Article.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error searching news: $e');
      return [];
    }
  }
}
