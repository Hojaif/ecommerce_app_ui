import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/OrderModel.dart';

class MyOrdersController extends GetxController {
  var selectedTab = 0.obs;
  var isLoading = false.obs;

  final List<String> orderTabs = [
    'All',
    'Pending',
    'Confirmed',
    'Shipped',
    'Delivered',
    'Cancelled',
  ];

  // Sample orders data
  final RxList<OrderModel> _allOrders = <OrderModel>[
    OrderModel(
      id: 'ORD-001',
      productName: 'Wireless Bluetooth Headphones',
      productImage: 'headphones',
      price: 89.99,
      quantity: 1,
      orderDate: DateTime.now().subtract(const Duration(days: 2)),
      status: OrderStatus.shipped,
      trackingNumber: 'TN123456789',
    ),
    OrderModel(
      id: 'ORD-002',
      productName: 'Smart Watch Series 6',
      productImage: 'watch',
      price: 299.99,
      quantity: 1,
      orderDate: DateTime.now().subtract(const Duration(days: 5)),
      status: OrderStatus.delivered,
      trackingNumber: 'TN987654321',
    ),
    OrderModel(
      id: 'ORD-003',
      productName: 'USB-C Power Bank',
      productImage: 'powerbank',
      price: 45.99,
      quantity: 2,
      orderDate: DateTime.now().subtract(const Duration(days: 1)),
      status: OrderStatus.confirmed,
      trackingNumber: 'TN456789123',
    ),
    OrderModel(
      id: 'ORD-004',
      productName: 'Wireless Mouse',
      productImage: 'mouse',
      price: 29.99,
      quantity: 1,
      orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      status: OrderStatus.pending,
      trackingNumber: 'TN789123456',
    ),
    OrderModel(
      id: 'ORD-005',
      productName: 'Phone Case Premium',
      productImage: 'phonecase',
      price: 19.99,
      quantity: 1,
      orderDate: DateTime.now().subtract(const Duration(days: 10)),
      status: OrderStatus.cancelled,
      trackingNumber: 'TN147258369',
    ),
  ].obs;

  List<OrderModel> get filteredOrders {
    if (selectedTab.value == 0) return _allOrders; // All orders

    OrderStatus status = OrderStatus.values[selectedTab.value - 1];
    return _allOrders.where((order) => order.status == status).toList();
  }

  void selectTab(int index) {
    selectedTab.value = index;
  }

  void trackOrder(String orderId) {
    Get.snackbar(
      'Tracking Order',
      'Tracking details for order $orderId',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  void reorderItem(String orderId) {
    Get.snackbar(
      'Reorder',
      'Item added to cart for reorder',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void cancelOrder(String orderId) {
    Get.dialog(
      AlertDialog(
        title: const Text('Cancel Order'),
        content: const Text('Are you sure you want to cancel this order?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('No')),
          TextButton(
            onPressed: () {
              // Update order status to cancelled
              int index = _allOrders.indexWhere((order) => order.id == orderId);
              if (index != -1) {
                _allOrders[index] = OrderModel(
                  id: _allOrders[index].id,
                  productName: _allOrders[index].productName,
                  productImage: _allOrders[index].productImage,
                  price: _allOrders[index].price,
                  quantity: _allOrders[index].quantity,
                  orderDate: _allOrders[index].orderDate,
                  status: OrderStatus.cancelled,
                  trackingNumber: _allOrders[index].trackingNumber,
                );
              }
              Get.back();
              Get.snackbar(
                'Order Cancelled',
                'Your order has been cancelled successfully',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            },
            child: const Text('Yes', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void refreshOrders() async {
    isLoading.value = true;
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    Get.snackbar(
      'Orders Refreshed',
      'Your orders have been updated',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
