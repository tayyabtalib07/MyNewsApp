//import 'package:my_news_app/Models/news_channel_headline_models.dart';
import 'package:my_news_app/models/categories_news_models.dart';
import 'package:my_news_app/models/news_channel_headline_models.dart';
import 'package:my_news_app/repository/news_repository.dart';

class NewsViewModel {
  final _rep = NewsRepository();

  Future<NewsChannelsHeadlinesModels>? fetchNewsChannelsHeadlinesApi(
    String source,
  ) async {
    //String names = source;
    final response = await _rep.fetchNewsChannelsHeadlinesApi(source);
    return response;
  }
  
  Future<CategoriesNewsModels> fetchCtegoriesNewsApi(String category) async {
    final response = await _rep.fetchCtegoriesNewsApi(category);
    return response;
  }
}
