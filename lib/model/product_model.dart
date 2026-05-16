class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final int stock;
  final String category;
  final String brand;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.stock,
    required this.category,
    required this.brand,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'].toDouble(),
      thumbnail: json['thumbnail'],
      stock: json['stock'],
      category: json['category'] ?? 'Uncategorized',
      brand: json['brand'] ?? 'No Brand',
      rating: json['rating'] != null ? json['rating'].toDouble() : 0.0,
    );
  }
}