//domain layer has only intefaces of this repository, and implementation is in data layer
import 'package:movieclean/features/daily_news/domain/entities/article.dart';
import 'package:movieclean/core/resources/data_state.dart';

abstract class ArticleRepository {
  Future<DataState<List<ArticleEntity>>> getNewsArticles();
}
