import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ShoppingCartController.dart';

class OrderSummaryWidget extends StatelessWidget {
  const OrderSummaryWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShoppingCartController>();

    return Obx(() {
      if (!controller.hasItems) return const SizedBox.shrink();

      return Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  color: Colors.grey[600],
                  size: 20,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Order Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Subtotal
            _buildSummaryRow(
              'Subtotal (${controller.totalItems} items)',
              '\$${controller.subtotal.toStringAsFixed(2)}',
              isSubtotal: true,
            ),
            const SizedBox(height: 12),

            // Shipping
            _buildSummaryRow(
              'Shipping',
              controller.isFreeShipping
                  ? 'Free'
                  : '\$${controller.shippingCost.toStringAsFixed(2)}',
              isShipping: true,
              isFree: controller.isFreeShipping,
            ),
            const SizedBox(height: 12),

            // Tax
            _buildSummaryRow(
              'Tax',
              '\$${controller.taxAmount.toStringAsFixed(2)}',
            ),

            const SizedBox(height: 16),

            // Divider
            Container(height: 1, color: Colors.grey[200]),

            const SizedBox(height: 16),

            // Total
            Row(
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const Spacer(),
                Text(
                  '\$${controller.total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    bool isSubtotal = false,
    bool isShipping = false,
    bool isFree = false,
  }) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSubtotal ? FontWeight.w600 : FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const Spacer(),
        if (isShipping && isFree)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.green[100],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'Free',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.green[700],
              ),
            ),
          )
        else
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSubtotal ? FontWeight.w700 : FontWeight.w600,
              color: isSubtotal ? Colors.blue : Colors.black,
            ),
          ),
      ],
    );
  }
}
