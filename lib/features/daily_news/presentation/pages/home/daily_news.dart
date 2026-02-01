import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movieclean/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:movieclean/features/daily_news/presentation/bloc/article/remote/remote_article_state.dart';

class DailyNews extends StatelessWidget {
  const DailyNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppbar(), body: _buildBody());
  }
}

_buildAppbar() {
  return AppBar(title: const Text("Daily News"));
}

_buildBody() {
  return BlocBuilder<RemoteArticlesBloc, RemoteArticleState>(
    builder: (_, state) {
      if (state is RemoteArticleLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (state is RemoteArticleError) {
        return Center(child: Text(state.error.toString()));
      }
      if (state is RemoteArticleDone) {
        return ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(
              title: Text('${state.articles![index].title}'),
              //subtitle: Text(state.articles![index].description),
            );
          },
          itemCount: state.articles!.length,
        );
      }
      return const SizedBox();
    },
  );
}
