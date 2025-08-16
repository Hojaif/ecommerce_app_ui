import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ProductDetailsController.dart';

class SizeSelector extends StatelessWidget {
  const SizeSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailsController>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Size',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(
              controller.currentProduct.sizes.length,
              (index) => Obx(
                () => GestureDetector(
                  onTap: () => controller.selectSize(index),
                  child: Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: controller.selectedSizeIndex.value == index
                          ? Color(0xFF8B5CF6)
                          : Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: controller.selectedSizeIndex.value == index
                            ? Color(0xFF8B5CF6)
                            : Colors.grey[300]!,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        controller.currentProduct.sizes[index],
                        style: TextStyle(
                          color: controller.selectedSizeIndex.value == index
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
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
