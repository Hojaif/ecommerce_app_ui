import 'package:get/get.dart';
import 'package:flutter/material.dart';

class CheckoutController extends GetxController {
  var selectedDeliveryMethod = 'standard'.obs;
  var selectedPaymentMethod = 'card'.obs;

  void selectDeliveryMethod(String method) {
    selectedDeliveryMethod.value = method;
  }

  void selectPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
  }

  void placeOrder() {
    Get.snackbar(
      'Order Placed',
      'Your order has been placed successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}
