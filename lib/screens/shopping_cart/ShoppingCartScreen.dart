import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'components/CartActionButtons.dart';
import 'components/CartItemWidget.dart';
import 'components/FreeDeliveryBanner .dart';
import 'components/OrderSummaryWidget.dart';
import 'components/ShoppingCartAppBar.dart';
import 'controllers/ShoppingCartController.dart';

class ShoppingCartScreen extends StatelessWidget {
  const ShoppingCartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    Get.put(ShoppingCartController());
    final controller = Get.find<ShoppingCartController>();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: const ShoppingCartAppBar(),
      body: Obx(() {
        // Empty Cart State
        if (!controller.hasItems) {
          return _buildEmptyCart();
        }

        // Cart with Items
        return Column(
          children: [
            // Cart Items List
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 8),
                child: Column(
                  children: [
                    // Free Delivery Banner
                    const FreeDeliveryBanner(),

                    // Cart Items
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: controller.cartItems
                            .map((item) => CartItemWidget(item: item))
                            .toList(),
                      ),
                    ),

                    // Order Summary
                    const OrderSummaryWidget(),

                    // Bottom padding for action buttons
                    const SizedBox(height: 20),
                    CartActionButtons(),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Empty Cart Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 60,
                color: Colors.blue[300],
              ),
            ),

            const SizedBox(height: 24),

            // Empty Cart Title
            const Text(
              'Your cart is empty',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Looks like you haven\'t added\nanything to your cart yet',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                height: 1.4, // Fixed: added a value for height
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
