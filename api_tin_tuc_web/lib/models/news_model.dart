// lib/models/news_model.dart
class NewsArticle {
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;
  final String? author;
  final Source? source;

  NewsArticle({
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.author,
    this.source,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      title: json['title'] ?? 'Không có tiêu đề',
      description: json['description'] ?? 'Không có mô tả',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      content: json['content'] ?? 'Không có nội dung',
      author: json['author'] ?? 'Không rõ tác giả',
      source: json['source'] != null ? Source.fromJson(json['source']) : null,
    );
  }
}

class Source {
  final String? id;
  final String? name;

  Source({this.id, this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(id: json['id'], name: json['name']);
  }
}

class NewsResponse {
  final String? status;
  final int? totalResults;
  final List<NewsArticle> articles;

  NewsResponse({this.status, this.totalResults, required this.articles});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    List<NewsArticle> articles = [];
    if (json['articles'] != null) {
      articles = (json['articles'] as List)
          .map((article) => NewsArticle.fromJson(article))
          .toList();
    }

    return NewsResponse(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: articles,
    );
  }
}
