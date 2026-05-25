class Product {
  final int id;
  final String title;
  final int price;
  final String description;
  final String categoryImage;
  final List<String> images;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.categoryImage,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      categoryImage: json['category']['image'],
      images: List<String>.from(json['images']),
    );
  }
}