import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ProfileController.dart';
import 'MenuItemComponent.dart';

class AccountMenu extends StatelessWidget {
  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Text(
            'Account',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        MenuItemComponent(
          icon: Icons.shopping_bag_outlined,
          title: 'My Orders',
          iconColor: Colors.orange,
          onTap: () => Get.toNamed('/orders'),
        ),
        MenuItemComponent(
          icon: Icons.favorite_outline,
          title: 'Wishlist',
          iconColor: Colors.red,
          onTap: () => Get.toNamed('/wishlist'),
        ),
        MenuItemComponent(
          icon: Icons.location_on_outlined,
          title: 'Addresses',
          iconColor: Colors.blue,
          onTap: () => Get.toNamed('/addresses'),
        ),
        MenuItemComponent(
          icon: Icons.payment,
          title: 'Payment Methods',
          iconColor: Colors.green,
          onTap: () => Get.toNamed('/payment-methods'),
        ),
        MenuItemComponent(
          icon: Icons.notifications_outlined,
          title: 'Notifications',
          iconColor: Colors.purple,
          onTap: () => Get.toNamed('/notifications'),
        ),
        MenuItemComponent(
          icon: Icons.settings_outlined,
          title: 'Settings',
          iconColor: Colors.grey,
          onTap: () => Get.toNamed('/settings'),
        ),
      ],
    );
  }
}
