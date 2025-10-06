class homeModel{
  final String status;
  final int totalResults;
  final List<articleModel>articles;

  homeModel({required this.status,
    required this.totalResults,
    required this.articles});
  factory homeModel.fromjson(Map<String,dynamic>json){
    return homeModel(
        status: json['status'],
        totalResults: json['totalResults'],
        articles: (json['articles'] as List <dynamic>).map((e)=>articleModel.fromjson(e)).toList(),
    );
  }
}

class articleModel{
  final String? author;
  final String? title;
  final String ?description;
  final String? url;
  final String ?urlToImage;
  final String ?publishedAt;
  final String ?content;

  articleModel({required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content});
  factory articleModel.fromjson(Map<String,dynamic>json){
    return articleModel(
        author: json['auther'],
        title: json['title'],
        description: json['description'],
        url:json['url'] ,
        urlToImage: json['urlToImage'],
        publishedAt: json['publishedAt'],
        content:json[' content'],);
  }
}