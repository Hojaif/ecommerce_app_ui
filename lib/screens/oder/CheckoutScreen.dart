import 'package:ecommerch/screens/oder/components/PlaceOrderButton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'components/CheckoutSteps.dart';
import 'components/DeliveryMethodCard.dart' show DeliveryMethodCard;
import 'components/OrderSummaryCard.dart';
import 'components/PaymentMethodCard.dart' show PaymentMethodCard;
import 'components/ShippingAddressCard.dart';
import 'controllers/CheckoutController.dart';

class CheckoutScreen extends StatelessWidget {
  final CheckoutController controller = Get.put(CheckoutController());

  CheckoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CheckoutSteps(),
            const SizedBox(height: 24),
            const ShippingAddressCard(),
            const SizedBox(height: 16),
            DeliveryMethodCard(controller: controller),
            const SizedBox(height: 16),
            PaymentMethodCard(controller: controller),
            const SizedBox(height: 16),
            const OrderSummaryCard(),
            const SizedBox(height: 24),
            PlaceOrderButton(controller: controller),
          ],
        ),
      ),
    );
  }
}
