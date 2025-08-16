import 'package:ecommerch/screens/home/HomeScreen.dart';
import 'package:get/get.dart';

import '../screens/category/CategoryScreen.dart';
import '../screens/oder/MyOrdersScreen.dart';
import '../screens/product/ProductDetailsScreen.dart';
import '../screens/profile/ProfileScreen.dart';
import '../screens/shopping_cart/ShoppingCartScreen.dart';
import '../screens/wishlist/WishlistScreen.dart';

class AppRoutes {
  static const main = '/';
  static const category = '/category';
  static const productDetails = '/product-details';
  static const wishlist = '/wishlist';
  static const profile = '/profile';
  static const cart = '/cart';
  static const orders = '/orders';

  static final routes = [
    GetPage(name: home, page: () => HomeScreen()),
    GetPage(name: orders, page: () => MyOrdersScreen()),
    GetPage(name: wishlist, page: () => WishlistScreen()),
    GetPage(name: profile, page: () => ProfileScreen()),
    GetPage(name: cart, page: () => ShoppingCartScreen()),
    GetPage(name: category, page: () => CategoryScreen()),
    GetPage(name: productDetails, page: () => ProductDetailsScreen()),
  ];
}
