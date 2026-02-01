//data model for article entity in domain layer

//fileds of this model should be same as entity model
import 'package:movieclean/features/daily_news/domain/entities/article.dart';

//why do we use model class and not entity class directly?
//because entity class is in domain layer and we should not import domain layer in data layer
//domain layer should be independent of data layer or any layer
class ArticleModel extends ArticleEntity {
  const ArticleModel({
    int? id,
    String? author,
    String? title,
    String? description,
    String? url,
    String? urlToImage,
    String? publishedAt,
    String? content,
  }) : super(
         id: id,
         author: author,
         title: title,
         description: description,
         url: url,
         urlToImage: urlToImage,
         publishedAt: publishedAt,
         content: content,
       );
  factory ArticleModel.fromJson(Map<String, dynamic> map) {
    return ArticleModel(
      id: map['id'] ?? 0,
      author: map['author'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      url: map['url'] ?? '',
      urlToImage: map['urlToImage'] ?? '',
      publishedAt: map['publishedAt'] ?? '',
      content: map['content'] ?? '',
    );
  }
}

class NewsResponse {
  final List<ArticleModel> articles;

  NewsResponse.fromJson(Map<String, dynamic> json)
    : articles = (json['articles'] as List)
          .map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
          .toList();
}
