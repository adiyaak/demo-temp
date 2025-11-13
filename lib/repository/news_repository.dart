import 'dart:convert';

import 'package:demo/models/categories_new_model.dart';
import 'package:demo/models/news_channels_headlines_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;


class NewsRepository {
  final String apiKey = "a5c78e9071c04bd9ba4f82531a5854ea";

  Future<NewsChannelsHeadlinesModel> fetchBbcNewsHeadlines() async {
    String url = "https://newsapi.org/v2/top-headlines?sources=bbc-news&apiKey=$apiKey";
    final response = await http.get(Uri.parse(url));
    if (kDebugMode) print(response.body);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error fetching BBC News');
  }

  Future<NewsChannelsHeadlinesModel> fetchAryNewsHeadlines() async {
    String url = "https://newsapi.org/v2/top-headlines?sources=ary-news&apiKey=$apiKey";
    final response = await http.get(Uri.parse(url));
    if (kDebugMode) print(response.body);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error fetching ARY News');
  }

  Future<NewsChannelsHeadlinesModel> fetchCnnNewsHeadlines() async {
    String url = "https://newsapi.org/v2/top-headlines?sources=cnn&apiKey=$apiKey";
    final response = await http.get(Uri.parse(url));
    if (kDebugMode) print(response.body);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error fetching CNN News');
  }

  Future<CategoriesNewsModel> fetchCategoriesNewsApi(String category) async {
    String url = "https://newsapi.org/v2/everything?q=$category&apiKey=$apiKey";
    final response = await http.get(Uri.parse(url));
    if (kDebugMode) print(response.body);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return CategoriesNewsModel.fromJson(body);
    }
    throw Exception('Error fetching CNN News');
  }
}
