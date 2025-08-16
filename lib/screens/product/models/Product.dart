import 'ProductColor.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final double originalPrice;
  final double rating;
  final int reviews;
  final bool isOnSale;
  final String description;
  final String category;
  final List<String> features;
  final List<ProductColor> colors;
  final List<String> sizes;
  final List<String> images;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.originalPrice = 0.0,
    required this.rating,
    required this.reviews,
    this.description = '',
    this.features = const [],
    this.colors = const [],
    this.sizes = const [],
    this.images = const [],
    this.isOnSale = false,
    this.category = 'General',
  });
}
