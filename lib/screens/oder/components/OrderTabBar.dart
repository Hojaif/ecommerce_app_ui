import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/MyOrdersController.dart';

class OrderTabBar extends StatelessWidget {
  const OrderTabBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MyOrdersController controller = Get.find();

    return Container(
      height: 50,
      color: Colors.white,
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.orderTabs.length,
          itemBuilder: (context, index) {
            bool isSelected = controller.selectedTab.value == index;
            return GestureDetector(
              onTap: () => controller.selectTab(index),
              child: Container(
                margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF6C5CE7)
                      : Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    controller.orderTabs[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[600],
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
