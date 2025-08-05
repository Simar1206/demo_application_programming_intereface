import 'dart:convert';
import 'package:http/http.dart' as http;



class ApiModel {
  final List<Article> articles;

  ApiModel({required this.articles});

// * If no new list is provided, it reuses the current list (this.articles).
  ApiModel copyWith({List<Article>? articles}) =>
      ApiModel(articles: articles ?? this.articles);

  factory ApiModel.fromJson(Map<String, dynamic> json) => ApiModel(
    articles: List<Article>.from(
      // * x stands for one article's JSON during each iteration of the map
      json["articles"].map((x) => Article.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "articles": List<dynamic>.from(articles.map((x) => x.toJson())),
  };
}

class Article {
  final String author;
  final String title;
  final String description;
  final DateTime publishedAt;
  final String content;

  Article({
    required this.author,
    required this.title,
    required this.description,
    required this.publishedAt,
    required this.content,
  });

  Article copyWith({
    String? author,
    String? title,
    String? description,
    DateTime? publishedAt,
    String? content,
  }) => Article(
    author: author ?? this.author,
    title: title ?? this.title,
    description: description ?? this.description,
    publishedAt: publishedAt ?? this.publishedAt,
    content: content ?? this.content,
  );

  factory Article.fromJson(Map<String, dynamic> json) => Article(
    author: json["author"] ?? 'N/A',
    title: json["title"] ?? 'N/A',
    description: json["description"] ?? 'N/A',
    publishedAt: DateTime.parse(json["publishedAt"]) ?? DateTime.now(),
    content: json["content"] ?? 'N/A',
  );

  Map<String, dynamic> toJson() => {
    "author": author,
    "title": title,
    "description": description,
    "publishedAt": publishedAt,
    "content": content,
  };
}

Future<dynamic> testApi() async {
  final result = await http.get(
    //Uri.parse('https://jsonplaceholder.typicode.com/todos/'),
    Uri.parse(
      'https://newsapi.org/v2/everything?q=tesla&from=2025-06-28&sortBy=publishedAt&apiKey=1211e862b4f04038aaf951d01c5e81ce',
    ),
  );
  print('API Status Code: ${result.statusCode}'); // Add this line
  print('API Response Body: ${result.body}');

  if (result.statusCode == 200) {
    final dynamic jsonList = jsonDecode(result.body);
    return ApiModel.fromJson(jsonList);
  } else {
    throw Exception('Failed to load Api');
  }
}
