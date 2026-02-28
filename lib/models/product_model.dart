class ProductModel {
  final dynamic id;
  final String title;
  final double price;
  final String description;
  final String image;
  final String category;
  final RatingModel rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
    required this.category,
  });

  factory ProductModel.fromJson(dynamic jsonData) {
    return ProductModel(
      id: jsonData['id'],
      title: jsonData['title'] ?? '',
      price: (jsonData['price'] as num).toDouble(),
      description: jsonData['description'] ?? '',
      image: jsonData['image'] ?? '',
      category: jsonData['category'] ?? '',
      rating: RatingModel.fromJson(jsonData['rating'] ?? {}),
    );
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(dynamic jsonData) {
    final rateVal = jsonData != null && jsonData['rate'] != null ? (jsonData['rate'] as num).toDouble() : 0.0;
    final countVal = jsonData != null && jsonData['count'] != null ? (jsonData['count'] as num).toInt() : 0;
    return RatingModel(rate: rateVal, count: countVal);
  }
}
