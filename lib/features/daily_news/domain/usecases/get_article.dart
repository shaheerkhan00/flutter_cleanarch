import 'package:movieclean/features/daily_news/domain/entities/article.dart';
import 'package:movieclean/core/resources/data_state.dart';
import 'package:movieclean/core/usecases/usecase.dart';
import 'package:movieclean/features/daily_news/domain/repositry/article_repository.dart';

class GetArticleUseCase
    implements UseCase<DataState<List<ArticleEntity>>, void> {
  final ArticleRepository _articleRepository;
  GetArticleUseCase(this._articleRepository);
  @override
  Future<DataState<List<ArticleEntity>>> call({params}) {
    return _articleRepository.getNewsArticles();
  }
}
