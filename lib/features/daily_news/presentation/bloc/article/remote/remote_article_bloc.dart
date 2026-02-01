import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieclean/core/resources/data_state.dart';
import 'package:movieclean/features/daily_news/domain/usecases/get_article.dart';
import 'package:movieclean/features/daily_news/presentation/bloc/article/remote/remote_article_state.dart';
import 'package:movieclean/features/daily_news/presentation/bloc/article/remote/remote_article_event.dart';

class RemoteArticlesBloc extends Bloc<RemoteArticleEvent, RemoteArticleState> {
  final GetArticleUseCase _getArticleUseCase;
  RemoteArticlesBloc(this._getArticleUseCase)
    : super(const RemoteArticleLoading()) {
    on<GetArticles>(onGetArticles);
  }
  void onGetArticles(
    GetArticles event,
    Emitter<RemoteArticleState> emit,
  ) async {
    final datastate = await _getArticleUseCase();
    if (datastate is DataSuccess && datastate.data!.isNotEmpty) {
      emit(RemoteArticleDone(articles: datastate.data!));
    }
    if (datastate is DataFailed) {
      emit(RemoteArticleError(error: datastate.error!));
    }
  }
}
