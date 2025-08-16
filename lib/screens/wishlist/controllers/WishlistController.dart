import 'package:get/get.dart';

import '../../product/models/Product.dart';

class WishlistController extends GetxController {
  var searchText = ''.obs;
  var selectedCategory = 'All'.obs;
  var isLoading = false.obs;

  // Categories
  final List<String> categories = ['All', 'Electronics', 'Fashion', 'Home'];

  // Sample wishlist items
  var wishlistItems = <Product>[
    Product(
      id: '1',
      name: 'Premium Wireless Headphones',
      price: 79,
      originalPrice: 99,
      image: 'assets/headphones.jpg',
      category: 'Electronics',
      rating: 4.5,
      reviews: 120,
    ),
    Product(
      id: '2',
      name: 'Smart Fitness Watch',
      price: 149,
      image: 'assets/watch.jpg',
      category: 'Electronics',
      rating: 4.2,
      reviews: 85,
    ),
    Product(
      id: '3',
      name: 'Bluetooth Speaker Pro',
      price: 95,
      originalPrice: 109,
      image: 'assets/speaker.jpg',
      category: 'Electronics',
      rating: 4.5,
      reviews: 120,
    ),
    Product(
      id: '4',
      name: 'Wireless Charging Pad',
      price: 35,
      image: 'assets/charger.jpg',
      category: 'Electronics',
      rating: 4.0,
      reviews: 60,
    ),
  ].obs;

  // Computed properties
  List<Product> get filteredItems {
    var items = wishlistItems.where((item) {
      bool matchesSearch = item.name.toLowerCase().contains(
        searchText.value.toLowerCase(),
      );
      bool matchesCategory =
          selectedCategory.value == 'All' ||
          item.category == selectedCategory.value;
      return matchesSearch && matchesCategory;
    }).toList();
    return items;
  }

  int get itemCount => filteredItems.length;

  // Methods
  void updateSearchText(String text) {
    searchText.value = text;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }
}
