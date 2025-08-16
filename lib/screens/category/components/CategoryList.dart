import 'package:ecommerch/screens/category/components/CategoryItemCard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../home/controllers/HomeController.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Container(
      height: 100,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.categories.length,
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
    );
  }
}
