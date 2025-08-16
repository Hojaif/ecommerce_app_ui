import 'package:ecommerch/MainScreen.dart';
import 'package:ecommerch/utils/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ShopApp',
      theme: lightEcommerceTheme,
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
