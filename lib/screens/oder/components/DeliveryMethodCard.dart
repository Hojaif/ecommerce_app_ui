import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/CheckoutController.dart';

class DeliveryMethodCard extends StatelessWidget {
  final CheckoutController controller;

  const DeliveryMethodCard({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Delivery Method',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Obx(
            () => Column(
              children: [
                _buildDeliveryOption(
                  'standard',
                  Icons.local_shipping,
                  'Standard Delivery',
                  '5-7 business days',
                  'Free',
                  controller.selectedDeliveryMethod.value == 'standard',
                ),
                const SizedBox(height: 12),
                _buildDeliveryOption(
                  'express',
                  Icons.flash_on,
                  'Express Delivery',
                  '2-3 business days',
                  '\$12.99',
                  controller.selectedDeliveryMethod.value == 'express',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryOption(
    String value,
    IconData icon,
    String title,
    String subtitle,
    String price,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () => controller.selectDeliveryMethod(value),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF6C5CE7) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected
              ? const Color(0xFF6C5CE7).withOpacity(0.05)
              : Colors.white,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFF6C5CE7), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: price == 'Free' ? Colors.green : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
