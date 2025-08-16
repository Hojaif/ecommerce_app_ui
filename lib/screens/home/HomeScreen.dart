import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../category/components/CategoryList.dart';
import '../../widgets/SearchBar.dart';
import '../../widgets/SectionHeader.dart';
import 'components/CustomAppBar.dart';
import 'components/FlashSaleCard.dart';
import 'components/ProductCard.dart';
import 'components/ProductGrid.dart';
import 'controllers/HomeController.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ModernAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SearchBarVariants.elevated(
              hintText: 'Search with shadow...',
              onChanged: (value) {},
            ),
            const CategoryList(),
            const FlashSaleCard(),
            SectionHeader(title: 'Featured Products', onSeeAllPressed: () {}),
            const SizedBox(height: 8),
            SizedBox(
              height: 270,
              child: Obx(() {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.featuredProducts.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: controller.featuredProducts[index],
                    );
                  },
                );
              }),
            ),
            const SizedBox(height: 24),
            SectionHeader(title: 'All Products', onSeeAllPressed: () {}),
            ProductGrid(products: controller.allProducts),
          ],
        ),
      ),
    );
  }
}
