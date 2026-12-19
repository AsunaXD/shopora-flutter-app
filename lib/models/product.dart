class ProductRating {
  const ProductRating({
    required this.rate,
    required this.count,
  });

  final double rate;
  final int count;

  factory ProductRating.fromJson(Map<String, dynamic> json) {
    return ProductRating(
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }
}

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final ProductRating rating;

  bool get isClothing =>
      category == "men's clothing" || category == "women's clothing";

  String get displayCategory {
    switch (category) {
      case "men's clothing":
        return "Men's";
      case "women's clothing":
        return "Women's";
      case 'jewelery':
        return 'Jewelry';
      case 'electronics':
        return 'Electronics';
      default:
        return category;
    }
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      title: (json['title'] as String?) ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: (json['description'] as String?) ?? '',
      category: (json['category'] as String?) ?? '',
      image: (json['image'] as String?) ?? '',
      rating: ProductRating.fromJson(
        (json['rating'] as Map<String, dynamic>?) ?? const {},
      ),
    );
  }
}
