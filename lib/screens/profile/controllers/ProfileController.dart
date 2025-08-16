import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  // Observable variables
  var userName = 'Sarah Johnson'.obs;
  var userEmail = 'sarah.johnson@email.com'.obs;
  var profileImageUrl = ''.obs;

  // Stats
  var ordersCount = 3.obs;
  var wishlistCount = 2.obs;
  var addressCount = 15.obs;

  // Loading states
  var isLoading = false.obs;
  var isEditing = false.obs;

  // Methods
  void updateProfile(String name, String email) {
    userName.value = name;
    userEmail.value = email;
    Get.snackbar('Success', 'Profile updated successfully');
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              Get.offAllNamed('/login');
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
