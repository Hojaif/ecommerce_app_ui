import 'package:ecommerch/screens/oder/components/OrderTabBar.dart';
import 'package:ecommerch/screens/oder/components/OrdersList.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/MyOrdersController.dart';

class MyOrdersScreen extends StatelessWidget {
  final MyOrdersController controller = Get.put(MyOrdersController());

  MyOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              // Implement search functionality
              Get.snackbar('Search', 'Search functionality to be implemented');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const OrderTabBar(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => controller.refreshOrders(),
              child: const OrdersList(),
            ),
          ),
        ],
      ),
    );
  }
}
