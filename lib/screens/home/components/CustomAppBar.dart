import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ModernAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ModernAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      leading: Container(
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xFF8B5CF6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: IconButton(
          icon: Icon(Icons.menu, color: Colors.white, size: 20),
          onPressed: () {},
          padding: EdgeInsets.zero,
        ),
      ),
      title: Text(
        'ShopApp',
        style: TextStyle(
          color: Color(0xFF8B5CF6),
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: false,
      actions: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              Icons.notifications_outlined,
              color: Colors.grey[600],
              size: 22,
            ),
            onPressed: () {},
          ),
        ),

        Container(
          margin: EdgeInsets.only(right: 8, left: 4),
          child: _buildCartIcon(),
        ),
      ],
    );
  }

  Widget _buildCartIcon() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: Colors.grey[600],
              size: 22,
            ),
            onPressed: () {},
          ),
        ),

        Positioned(
          right: 6,
          top: 6,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Color(0xFFEC4899),
              borderRadius: BorderRadius.circular(10),
            ),
            constraints: BoxConstraints(minWidth: 18, minHeight: 18),
            child: Text(
              '3',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CustomAppBarWithController extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBarWithController({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      leading: Container(
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xFF8B5CF6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: IconButton(
          icon: Icon(Icons.menu, color: Colors.white, size: 20),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
          padding: EdgeInsets.zero,
        ),
      ),
      title: Text(
        'ShopApp',
        style: TextStyle(
          color: Color(0xFF8B5CF6),
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: false,
      actions: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              Icons.notifications_outlined,
              color: Colors.grey[600],
              size: 22,
            ),
            onPressed: () {
              Get.toNamed('/notifications');
            },
          ),
        ),

        Container(
          margin: EdgeInsets.only(right: 8, left: 4),
          child: Obx(() {
            int cartCount = 3;

            return Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.grey[600],
                      size: 22,
                    ),
                    onPressed: () {
                      Get.toNamed('/cart');
                    },
                  ),
                ),

                if (cartCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: cartCount > 9 ? 4 : 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFEC4899),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: BoxConstraints(minWidth: 18, minHeight: 18),
                      child: Text(
                        cartCount > 99 ? '99+' : '$cartCount',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          }),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
