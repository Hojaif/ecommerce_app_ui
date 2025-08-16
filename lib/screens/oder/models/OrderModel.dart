class OrderModel {
  final String id;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;
  final DateTime orderDate;
  final OrderStatus status;
  final String trackingNumber;

  OrderModel({
    required this.id,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
    required this.orderDate,
    required this.status,
    required this.trackingNumber,
  });
}

enum OrderStatus { pending, confirmed, shipped, delivered, cancelled }
