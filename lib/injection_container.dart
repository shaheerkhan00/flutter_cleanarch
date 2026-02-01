import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:movieclean/features/daily_news/data/data_sources/remote/news_api_service.dart';
import 'package:movieclean/features/daily_news/data/repository/article_repository_impl.dart';
import 'package:movieclean/features/daily_news/domain/repositry/article_repository.dart';
import 'package:movieclean/features/daily_news/domain/usecases/get_article.dart';
import 'package:movieclean/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependancies() async {
  sl.registerSingleton<Dio>(Dio());
  //dependancies
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));

  sl.registerSingleton<ArticleRepository>(ArticleRepositoryImpl(sl()));

  //usecases
  sl.registerSingleton<GetArticleUseCase>(GetArticleUseCase(sl()));

  //presentation layer blocs can be registered here as factory not singleton
  sl.registerFactory<RemoteArticlesBloc>(
    () => RemoteArticlesBloc(sl<GetArticleUseCase>()),
  );
}
