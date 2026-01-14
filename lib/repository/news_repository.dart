import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:my_news_app/models/categories_news_models.dart';
import 'package:my_news_app/models/news_channel_headline_models.dart';

class NewsRepository {
  Future<NewsChannelsHeadlinesModels> fetchNewsChannelsHeadlinesApi(
    String source,
  ) async {
    String url =
        'https://newsapi.org/v2/top-headlines?sources=$source&apiKey=27c296bb04364b3998fcba2aa083f2c4';

    final response = await http.get(Uri.parse(url));
    if (kDebugMode) {
      print(response.body);
    }
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModels.fromJson(body);
    }
    throw Exception('Error');
  }

  Future<CategoriesNewsModels> fetchCtegoriesNewsApi(String category) async {
    String url =
        'https://newsapi.org/v2/everything?q=$category&apiKey=27c296bb04364b3998fcba2aa083f2c4';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      print('Success');
      final body = jsonDecode(response.body);
      return CategoriesNewsModels.fromJson(body);
    }
    throw Exception('Error Fetching Data');
  }
}
