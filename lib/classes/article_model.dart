class ArticleModel {
  final String image;
  final String title;
  final String? description;

  ArticleModel({
    required this.image,
    required this.title,
    required this.description,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      image: json['urlToImage'] == null || json['urlToImage'] == ""
          ? "https://via.placeholder.com/150" // رابط لصورة افتراضية
          : json['urlToImage'], // استخدم الصورة الفعلية إذا كانت متاحة
      title: json['title'],
      description: json['description'],
    );
  }
}
