import 'package:ecommerch/screens/oder/components/EmptyOrdersWidget.dart';
import 'package:ecommerch/screens/oder/components/OrderCard.dart'
    show OrderCard;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/MyOrdersController.dart';
import '../models/OrderModel.dart';

class OrdersList extends StatelessWidget {
  const OrdersList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MyOrdersController controller = Get.find();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFF6C5CE7)),
        );
      }

      List<OrderModel> orders = controller.filteredOrders;

      if (orders.isEmpty) {
        return const EmptyOrdersWidget();
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          return OrderCard(order: orders[index]);
        },
      );
    });
  }
}
