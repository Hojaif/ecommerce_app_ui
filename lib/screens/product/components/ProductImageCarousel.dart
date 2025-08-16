import 'package:ecommerch/screens/product/controllers/ProductDetailsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({Key? key}) : super(key: key);

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _scaleController;
  late AnimationController _fadeController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scaleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailsController>();

    return Container(
      height: 350,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.grey.shade50,
                        Colors.grey.shade100,
                        Colors.white,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        spreadRadius: 0,
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        spreadRadius: 0,
                        blurRadius: 40,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.all(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        controller.changeImage(index);
                        _scaleController.forward().then((_) {
                          _scaleController.reverse();
                        });
                      },
                      itemCount: controller.currentProduct.images.length,
                      itemBuilder: (context, index) {
                        return AnimatedBuilder(
                          animation: _fadeController,
                          builder: (context, child) {
                            return FadeTransition(
                              opacity: _fadeController,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: RadialGradient(
                                    center: Alignment.center,
                                    radius: 0.8,
                                    colors: [
                                      Colors.white,
                                      Colors.grey.shade50,
                                      Colors.grey.shade100,
                                    ],
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    // Decorative circles
                                    Positioned(
                                      top: 30,
                                      right: 30,
                                      child: Container(
                                        width: 60,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.blue.withOpacity(0.05),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 40,
                                      left: 40,
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.purple.withOpacity(
                                            0.05,
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Main product icon
                                    Center(
                                      child: AnimatedBuilder(
                                        animation: _scaleController,
                                        builder: (context, child) {
                                          return Transform.scale(
                                            scale:
                                                1.0 +
                                                (_scaleController.value * 0.1),
                                            child: Container(
                                              width: 140,
                                              height: 140,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    Colors.blue.shade400,
                                                    Colors.purple.shade400,
                                                  ],
                                                ),
                                              ),
                                              child: const Icon(
                                                Icons.headphones,
                                                size: 70,
                                                color: Colors.white,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                // Favorite button
                Positioned(
                  top: 25,
                  right: 30,
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      size: 22,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Thumbnail row
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  controller.currentProduct.images.length,
                  (index) => GestureDetector(
                    onTap: () {
                      controller.changeImage(index);
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: controller.currentImageIndex.value == index
                          ? 65
                          : 55,
                      height: controller.currentImageIndex.value == index
                          ? 65
                          : 55,
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: controller.currentImageIndex.value == index
                              ? Color(0xFF8B5CF6)
                              : Colors.transparent,
                          width: 2,
                        ),
                        boxShadow: controller.currentImageIndex.value == index
                            ? [
                                BoxShadow(
                                  color: Colors.blue.withOpacity(0.3),
                                  spreadRadius: 0,
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  spreadRadius: 0,
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: controller.currentImageIndex.value == index
                              ? LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Colors.blue.shade50, Colors.white],
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.grey.shade100,
                                    Colors.grey.shade50,
                                  ],
                                ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.headphones,
                          size: controller.currentImageIndex.value == index
                              ? 28
                              : 24,
                          color: controller.currentImageIndex.value == index
                              ? Color(0xFF8B5CF6)
                              : Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Alternative minimal version
class ProductImageCarouselMinimal extends StatelessWidget {
  const ProductImageCarouselMinimal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductDetailsController>();

    return Container(
      height: 350,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              onPageChanged: controller.changeImage,
              itemCount: controller.currentProduct.images.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.white, Colors.grey.shade50],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        spreadRadius: 0,
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue.withOpacity(0.1),
                      ),
                      child: Icon(
                        Icons.headphones,
                        size: 50,
                        color: Colors.blue.shade600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Simple dot indicators
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.currentProduct.images.length,
                (index) => Container(
                  width: controller.currentImageIndex.value == index ? 20 : 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color: controller.currentImageIndex.value == index
                        ? Color(0xFF8B5CF6)
                        : Colors.grey.withOpacity(0.3),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
