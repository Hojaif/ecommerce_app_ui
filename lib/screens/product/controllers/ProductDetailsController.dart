import 'package:ecommerch/screens/product/models/Product.dart';
import 'package:ecommerch/screens/product/models/ProductColor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailsController extends GetxController {
  var currentImageIndex = 0.obs;
  var selectedColorIndex = 0.obs;
  var selectedSizeIndex = 0.obs;
  var quantity = 1.obs;
  var isFavorite = false.obs;
  var isAddingToCart = false.obs;

  late Product currentProduct;
  final relatedProducts = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with sample product data
    currentProduct = Product(
      id: '1',
      name: 'Premium Wireless Headphones',
      image: 'https://via.placeholder.com/300',
      price: 99.0,
      originalPrice: 149.0,
      rating: 4.5,
      reviews: 324,
      isOnSale: true,
      description:
          'Experience premium sound quality with these wireless headphones featuring active noise cancellation and 30-hour battery life.',
      features: [
        'Active Noise Cancellation',
        '30-hour battery life',
        'Premium sound quality',
        'Comfortable fit',
        'Quick charge technology',
      ],
      colors: [
        ProductColor(name: 'Black', color: Colors.black),
        ProductColor(name: 'Blue', color: Colors.blue),
        ProductColor(name: 'Red', color: Colors.red),
      ],
      sizes: ['S', 'M', 'L', 'XL'],
      images: [
        'https://via.placeholder.com/300',
        'https://via.placeholder.com/300/0000FF',
        'https://via.placeholder.com/300/FF0000',
        'https://via.placeholder.com/300',
        'https://via.placeholder.com/300/00FF00',
      ],
    );

    relatedProducts.addAll([
      Product(
        id: '2',
        name: 'Smart Watch',
        image: 'https://via.placeholder.com/150',
        price: 199.0,
        originalPrice: 249.0,
        rating: 4.0,
        reviews: 120,
        isOnSale: false,
        description:
            'Stay connected with this smart watch featuring fitness tracking and notifications.',
        features: [
          'Fitness tracking',
          'Heart rate monitor',
          'Sleep tracking',
          'Customizable watch faces',
        ],
        colors: [
          ProductColor(name: 'Black', color: Colors.black),
          ProductColor(name: 'Silver', color: Colors.grey),
        ],
        sizes: ['S', 'M', 'L'],
        images: [
          'https://via.placeholder.com/150',
          'https://via.placeholder.com/150/0000FF',
        ],
      ),
      Product(
        id: '3',
        name: 'Bluetooth Speaker',
        image: 'https://via.placeholder.com/150',
        price: 49.0,
        originalPrice: 79.0,
        rating: 4.2,
        reviews: 200,
        isOnSale: true,
        description:
            'Portable Bluetooth speaker with deep bass and long battery life.',
        features: [
          'Deep bass',
          'Water-resistant',
          'Long battery life',
          'Compact design',
        ],
        colors: [
          ProductColor(name: 'Black', color: Colors.black),
          ProductColor(name: 'Red', color: Colors.red),
        ],
        sizes: ['One Size'],
        images: [
          'https://via.placeholder.com/150',
          'https://via.placeholder.com/150/FF0000',
        ],
      ),
      Product(
        id: '4',
        name: 'Gaming Mouse',
        image: 'https://via.placeholder.com/150',
        price: 59.0,
        originalPrice: 89.0,
        rating: 4.8,
        reviews: 150,
        isOnSale: false,
        description:
            'High precision gaming mouse with customizable buttons and RGB lighting.',
        features: [
          'High precision sensor',
          'Customizable buttons',
          'RGB lighting',
          'Ergonomic design',
        ],
        colors: [
          ProductColor(name: 'Black', color: Colors.black),
          ProductColor(name: 'White', color: Colors.white),
        ],
        sizes: ['One Size'],
        images: [
          'https://via.placeholder.com/150',
          'https://via.placeholder.com/150/FFFFFF',
        ],
      ),
      Product(
        id: '5',
        name: 'Laptop Stand',
        image: 'https://via.placeholder.com/150',
        price: 29.0,
        originalPrice: 39.0,
        rating: 4.6,
        reviews: 80,
        isOnSale: true,
        description:
            'Adjustable laptop stand for better ergonomics and cooling.',
        features: [
          'Adjustable height',
          'Foldable design',
          'Cooling vents',
          'Lightweight and portable',
        ],
        colors: [
          ProductColor(name: 'Silver', color: Colors.grey),
          ProductColor(name: 'Black', color: Colors.black),
        ],
        sizes: ['One Size'],
        images: [
          'https://via.placeholder.com/150',
          'https://via.placeholder.com/150/000000',
        ],
      ),
    ]);
  }

  void changeImage(int index) {
    currentImageIndex.value = index;
  }

  void selectColor(int index) {
    selectedColorIndex.value = index;
  }

  void selectSize(int index) {
    selectedSizeIndex.value = index;
  }

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }

  Future<void> addToCart() async {
    isAddingToCart.value = true;

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    isAddingToCart.value = false;

    // Show success message
    Get.snackbar(
      'Success',
      'Product added to cart',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> buyNow() async {
    Get.snackbar(
      'Order Placed',
      'Proceeding to checkout...',
      backgroundColor: Colors.blue,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
