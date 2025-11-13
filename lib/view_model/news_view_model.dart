import 'package:demo/models/news_channels_headlines_model.dart';
import 'package:demo/models/categories_new_model.dart';
import 'package:demo/repository/news_repository.dart';

class NewsViewModel {
  final _rep = NewsRepository();

  // Fetch news dynamically based on source name
  Future<NewsChannelsHeadlinesModel> fetchNewsChannelsHeadlineApi(String source) {
    switch (source) {
      case 'bbc-news':
        return _rep.fetchBbcNewsHeadlines();
      case 'ary-news':
        return _rep.fetchAryNewsHeadlines();
      case 'cnn':
        return _rep.fetchCnnNewsHeadlines();
      default:
        return _rep.fetchBbcNewsHeadlines();
    }
  }
  Future<CategoriesNewsModel> fetchCategoriesNewsApi(String category) {
    return _rep.fetchCategoriesNewsApi(category);
  }
}

