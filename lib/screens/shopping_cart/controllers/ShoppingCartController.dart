import 'package:get/get.dart';

import '../models/CartItem.dart';

class ShoppingCartController extends GetxController {
  final RxList<CartItem> cartItems = <CartItem>[].obs;
  final RxBool isLoading = false.obs;
  final RxDouble shippingCost = 0.0.obs;
  final RxDouble taxRate = 0.08.obs; // 8% tax

  @override
  void onInit() {
    super.onInit();
    loadCartItems();
  }

  void loadCartItems() {
    // Sample data - replace with your API call
    cartItems.addAll([
      CartItem(
        id: '1',
        name: 'Premium Wireless Headphones',
        image: 'assets/images/headphones.png',
        price: 99.0,
        color: 'Black',
        size: 'One Size',
        initialQuantity: 2,
      ),
      CartItem(
        id: '2',
        name: 'Smart Fitness Watch',
        image: 'assets/images/watch.png',
        price: 149.0,
        color: 'Black',
        size: 'M',
        initialQuantity: 1,
      ),
      CartItem(
        id: '3',
        name: 'Minimalist Backpack',
        image: 'assets/images/backpack.png',
        price: 79.0,
        color: 'Black',
        size: 'L',
        initialQuantity: 1,
      ),
    ]);
  }

  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }

    final itemIndex = cartItems.indexWhere((item) => item.id == itemId);
    if (itemIndex != -1) {
      cartItems[itemIndex].quantity.value = newQuantity;
    }
  }

  void removeItem(String itemId) {
    cartItems.removeWhere((item) => item.id == itemId);
    Get.snackbar(
      'Item Removed',
      'Item has been removed from cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  double get subtotal {
    return cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  double get taxAmount {
    return subtotal * taxRate.value;
  }

  double get total {
    return subtotal + shippingCost.value + taxAmount;
  }

  int get totalItems {
    return cartItems.fold(0, (sum, item) => sum + item.quantity.value);
  }

  bool get hasItems => cartItems.isNotEmpty;

  bool get isFreeShipping => subtotal >= 100.0;

  void proceedToCheckout() {
    if (!hasItems) {
      Get.snackbar(
        'Cart Empty',
        'Please add items to cart before checkout',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.toNamed('/checkout');
    });
  }

  void continueShopping() {
    Get.back();
  }
}
