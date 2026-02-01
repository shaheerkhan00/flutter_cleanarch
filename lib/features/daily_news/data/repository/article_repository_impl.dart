import 'package:movieclean/core/constants/constants.dart';
import 'package:movieclean/core/resources/data_state.dart';
import 'package:movieclean/features/daily_news/data/data_sources/remote/news_api_service.dart';
import 'package:movieclean/features/daily_news/data/models/article.dart';
import 'package:movieclean/features/daily_news/domain/entities/article.dart';
import 'package:movieclean/features/daily_news/domain/repositry/article_repository.dart';
import 'package:dio/dio.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final NewsApiService _newsApiService;
  ArticleRepositoryImpl(this._newsApiService);
  @override
  //instead of article entity we will use model here
  Future<DataState<List<ArticleModel>>> getNewsArticles() async {
    try {
      final httpresponse = await _newsApiService.getNewsArticles(
        apiKey: newsAPIKey,
        country: country,
        category: category,
      );
      if (httpresponse.response.statusCode == 200) {
        return DataSuccess(httpresponse.data.articles);
      } else {
        return DataFailed(
          DioException(
            error: httpresponse.response.statusMessage,
            response: httpresponse.response,
            type: DioExceptionType.badResponse,
            requestOptions: httpresponse.response.requestOptions,
          ),
        );
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
