import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../widgets/SearchBar.dart';
import '../home/components/ProductCard.dart';
import 'components/CategoryFilter.dart';
import 'controllers/WishlistController.dart';

class WishlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(WishlistController());
    final controller = Get.find<WishlistController>();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'My Wishlist',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search bar
            BeautifulSearchBar(),
            // Category filter
            CategoryFilter(),
            // Items count
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Obx(
                () => Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${controller.itemCount} items in your wishlist',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ),
              ),
            ),
            // Products grid
            Obx(() {
              if (controller.filteredItems.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      SizedBox(height: 16),
                      Text(
                        'No items in wishlist',
                        style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                );
              }

              return GridView.builder(
                padding: EdgeInsets.all(8),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: controller.filteredItems.length,
                itemBuilder: (context, index) {
                  return ProductCard(product: controller.filteredItems[index]);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
