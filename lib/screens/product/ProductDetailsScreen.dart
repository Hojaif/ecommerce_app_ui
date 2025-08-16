import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/ActionButtons.dart';
import 'components/ColorSelector.dart';
import 'components/ProductDescription.dart';
import 'components/ProductDetailsAppBar.dart';
import 'components/ProductImageCarousel.dart';
import 'components/ProductInfo.dart';
import 'components/QuantitySelector.dart';
import 'components/RelatedProducts.dart';
import 'components/SizeSelector.dart';
import 'controllers/ProductDetailsController.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(ProductDetailsController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ProductDetailsAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProductImageCarousel(),
            const ProductInfo(),
            const SizedBox(height: 24),
            const ColorSelector(),
            const SizedBox(height: 24),
            const SizeSelector(),
            const SizedBox(height: 24),
            const QuantitySelector(),
            const SizedBox(height: 24),
            const ProductDescription(),
            const SizedBox(height: 24),
            const RelatedProducts(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: const ActionButtons(),
    );
  }
}
