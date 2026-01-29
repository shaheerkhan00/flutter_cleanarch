import 'package:movieclean/core/resources/data_state.dart';
import 'package:movieclean/features/daily_news/data/models/article.dart';
import 'package:movieclean/features/daily_news/domain/entities/article.dart';
import 'package:movieclean/features/daily_news/domain/repositry/article_repository.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  @override
  //instead of article entity we will use model here
  Future<DataState<List<ArticleModel>>> getNewsArticles() {
    // TODO: implement getNewsArticles
    throw UnimplementedError();
  }
}
