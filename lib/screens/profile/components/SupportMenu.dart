import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/ProfileController.dart';
import 'MenuItemComponent.dart';

class SupportMenu extends StatelessWidget {
  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Text(
            'Help & Support',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        MenuItemComponent(
          icon: Icons.help_outline,
          title: 'Help & Support',
          iconColor: Colors.blue,
          onTap: () => Get.toNamed('/help'),
        ),
        MenuItemComponent(
          icon: Icons.logout,
          title: 'Logout',
          iconColor: Colors.red,
          showArrow: false,
          onTap: controller.logout,
        ),
      ],
    );
  }
}
