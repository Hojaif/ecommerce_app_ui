import 'package:get/get.dart';

class CartItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String color;
  final String size;
  RxInt quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.color,
    required this.size,
    int initialQuantity = 1,
  }) : quantity = initialQuantity.obs;

  double get totalPrice => price * quantity.value;
}
