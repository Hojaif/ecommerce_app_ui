import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'components/AccountMenu.dart';
import 'components/ProfileHeader.dart';
import 'components/ProfileStats.dart';
import 'components/SupportMenu.dart';
import 'controllers/ProfileController.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert),
            onPressed: () {
              // Show more options
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ProfileHeader(),
            SizedBox(height: 20),
            ProfileStats(),
            SizedBox(height: 20),
            AccountMenu(),
            SizedBox(height: 10),
            SupportMenu(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
