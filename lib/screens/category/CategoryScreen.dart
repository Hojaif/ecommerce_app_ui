import 'package:ecommerch/screens/category/components/CategoryItemCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../screens/home/controllers/HomeController.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Obx(
              () => GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) {
                  final category = controller.categories[index];
                  return CategoryItemCard(
                    name: category.name,
                    icon: category.icon,
                    isSelected: category.isSelected,
                    onTap: () => controller.selectCategory(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
