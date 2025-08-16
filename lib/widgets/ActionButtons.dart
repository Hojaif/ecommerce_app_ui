import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screens/product/controllers/ProductDetailsController.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailsController>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 40,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Add to Cart - Outlined Button
            Expanded(
              flex: 1,
              child: Obx(
                () => OutlinedButton.icon(
                  onPressed: controller.isAddingToCart.value
                      ? null
                      : controller.addToCart,
                  icon: controller.isAddingToCart.value
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.blue,
                            ),
                          ),
                        )
                      : const Icon(Icons.shopping_cart_outlined, size: 20),
                  label: Text(
                    controller.isAddingToCart.value
                        ? 'Adding...'
                        : 'Add to Cart',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Color(0xFF8B5CF6),
                    side: BorderSide(
                      color: controller.isAddingToCart.value
                          ? Colors.grey.shade300
                          : Color(0xFF8B5CF6),
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: Colors.blue.withOpacity(0.02),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Buy Now - Filled Button
            Expanded(
              flex: 1,
              child: ElevatedButton.icon(
                onPressed: controller.buyNow,
                icon: const Icon(Icons.flash_on, size: 20, color: Colors.white),
                label: const Text(
                  'Buy Now',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF8B5CF6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 12,
                  ),
                  elevation: 4,
                  shadowColor: Color(0xFF8B5CF6).withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
