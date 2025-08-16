import 'package:ecommerch/screens/product/models/Product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../product/models/category_model.dart';

class HomeController extends GetxController {
  var selectedCategoryIndex = 0.obs;
  var searchText = ''.obs;
  var cartItemCount = 0.obs;

  final categories = <Category>[
    Category(name: 'All', icon: Icons.grid_view, isSelected: true),
    Category(name: 'Chair', icon: Icons.chair),
    Category(name: 'Table', icon: Icons.table_restaurant),
    Category(name: 'Sofa', icon: Icons.weekend),
    Category(name: 'Bed', icon: Icons.bed),
  ].obs;

  final featuredProducts = <Product>[
    Product(
      id: '1',
      name: 'Modern Chair',
      image: 'https://via.placeholder.com/150',
      price: 89.99,
      rating: 4.5,
      reviews: 123,
      isOnSale: true,
    ),
    Product(
      id: '2',
      name: 'Wooden Table',
      image: 'https://via.placeholder.com/150',
      price: 199.99,
      rating: 4.8,
      reviews: 89,
    ),
    Product(
      id: '3',
      name: 'Stylish Sofa',
      image: 'https://via.placeholder.com/150',
      price: 499.99,
      rating: 4.9,
      reviews: 200,
      isOnSale: true,
    ),
    Product(
      id: '4',
      name: 'Elegant Dining Table',
      image: 'https://via.placeholder.com/150',
      price: 349.99,
      rating: 4.6,
      reviews: 120,
    ),
  ].obs;

  final saleProducts = <Product>[
    Product(
      id: '3',
      name: 'Premium Sofa',
      image: 'https://via.placeholder.com/150',
      price: 299.99,
      originalPrice: 399.99,
      rating: 4.7,
      reviews: 156,
      isOnSale: true,
    ),
  ].obs;

  final allProducts = <Product>[
    Product(
      id: '4',
      name: 'Coffee Table',
      image: 'https://via.placeholder.com/150',
      price: 129.99,
      rating: 4.3,
      reviews: 67,
    ),
    Product(
      id: '5',
      name: 'Office Chair',
      image: 'https://via.placeholder.com/150',
      price: 159.99,
      rating: 4.6,
      reviews: 234,
    ),
    Product(
      id: '6',
      name: 'Dining Table',
      image: 'https://via.placeholder.com/150',
      price: 349.99,
      rating: 4.4,
      reviews: 98,
    ),
    Product(
      id: '7',
      name: 'Bookshelf',
      image: 'https://via.placeholder.com/150',
      price: 89.99,
      rating: 4.2,
      reviews: 45,
    ),
  ].obs;

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
    // Update categories selection state
    for (int i = 0; i < categories.length; i++) {
      categories[i] = Category(
        name: categories[i].name,
        icon: categories[i].icon,
        isSelected: i == index,
      );
    }
    categories.refresh();
  }

  void updateSearchText(String text) {
    searchText.value = text;
  }

  void addToCart() {
    cartItemCount.value++;
  }
}
