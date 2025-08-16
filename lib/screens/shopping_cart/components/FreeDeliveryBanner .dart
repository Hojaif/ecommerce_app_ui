import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ShoppingCartController.dart';

class FreeDeliveryBanner extends StatelessWidget {
  const FreeDeliveryBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShoppingCartController>();

    return Obx(() {
      if (!controller.hasItems) return const SizedBox.shrink();

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: controller.isFreeShipping
                ? [Colors.green[50]!, Colors.green[100]!]
                : [Colors.orange[50]!, Colors.orange[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: controller.isFreeShipping
                ? Colors.green[200]!
                : Colors.orange[200]!,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: controller.isFreeShipping
                    ? Colors.green[200]
                    : Colors.orange[200],
                shape: BoxShape.circle,
              ),
              child: Icon(
                controller.isFreeShipping ? Icons.local_shipping : Icons.timer,
                color: controller.isFreeShipping
                    ? Colors.green[700]
                    : Colors.orange[700],
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.isFreeShipping
                        ? 'Free Delivery'
                        : 'Almost there!',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: controller.isFreeShipping
                          ? Colors.green[700]
                          : Colors.orange[700],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    controller.isFreeShipping
                        ? 'Estimated delivery in 3-5 business days'
                        : 'Add \$${(100 - controller.subtotal).toStringAsFixed(0)} more for free shipping',
                    style: TextStyle(
                      fontSize: 12,
                      color: controller.isFreeShipping
                          ? Colors.green[600]
                          : Colors.orange[600],
                    ),
                  ),
                ],
              ),
            ),
            if (controller.isFreeShipping)
              Icon(Icons.check_circle, color: Colors.green[600], size: 24),
          ],
        ),
      );
    });
  }
}
