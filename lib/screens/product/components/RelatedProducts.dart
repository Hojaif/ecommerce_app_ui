import 'package:ecommerch/screens/home/components/ProductCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/SectionHeader.dart';
import '../controllers/ProductDetailsController.dart';

class RelatedProducts extends StatelessWidget {
  const RelatedProducts({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailsController>();

    return Column(
      children: [
        SectionHeader(title: 'Related Products', onSeeAllPressed: () {}),
        const SizedBox(height: 8),
        SizedBox(
          height: 270,
          child: Obx(
            () => ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.relatedProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(product: controller.relatedProducts[index]);
              },
            ),
          ),
        ),
      ],
    );
  }
}
