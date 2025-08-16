import 'package:ecommerch/screens/product/controllers/ProductDetailsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ColorSelector extends StatelessWidget {
  const ColorSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailsController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Color',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(
              controller.currentProduct.colors.length,
              (index) => Obx(
                () => GestureDetector(
                  onTap: () => controller.selectColor(index),
                  child: Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: controller.currentProduct.colors[index].color,
                      border: Border.all(
                        color: controller.selectedColorIndex.value == index
                            ? Color(0xFF8B5CF6)
                            : Colors.grey[300]!,
                        width: controller.selectedColorIndex.value == index
                            ? 3
                            : 1,
                      ),
                    ),
                    child: controller.selectedColorIndex.value == index
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
