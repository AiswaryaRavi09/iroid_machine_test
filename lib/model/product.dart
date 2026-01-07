class Product {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double price;
  final double originalPrice;
  final String currency;
  final double rating;
  final String reviewsCount;
  final bool hasWishlist;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.originalPrice,
    required this.currency,
    required this.rating,
    required this.reviewsCount,
    required this.hasWishlist,
    this.isFavorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image'] ?? '',
      price: _toDouble(json['price']),
      originalPrice: _toDouble(json['original_price']),
      currency: json['currency'] ?? '',
      rating: _toDouble(json['rating']),
      reviewsCount: json['reviews_count'] ?? '0',
      hasWishlist: json['has_wishlist'] ?? false,
    );
  }

  static double _toDouble(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v.toDouble();
    return double.tryParse(v.toString()) ?? 0;
  }

  double get discountPercentage {
    if (originalPrice <= price || originalPrice == 0) return 0;
    return ((originalPrice - price) / originalPrice) * 100;
  }
}
