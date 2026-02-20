import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/data/services/mock_data_service.dart';

class HomeController extends GetxController {
  // Dummy Categories
  final categories = [
    {'name': 'Electronics', 'icon': Icons.headphones},
    {'name': 'Men', 'icon': Icons.man},
    {'name': 'Women', 'icon': Icons.woman},
    {'name': 'Kids', 'icon': Icons.child_care},
    {'name': 'Home', 'icon': Icons.home},
  ];
  // Dummy Banners
  final banners = [
    {
      'title': 'JUST FOR YOU',
      'subtitle': 'NEW ARRIVALS',
      'color': Color(0xFFFFE0B2),
    }, // Orange
    {
      'title': 'SUMMER SALE',
      'subtitle': 'UP TO 50% OFF',
      'color': Color(0xFFB2DFDB),
    }, // Teal
    {
      'title': 'TECH DEALS',
      'subtitle': 'LATEST GADGETS',
      'color': Color(0xFFE1BEE7),
    }, // Purple
  ];

  // Dummy Brands
  final brands = [
    {'name': 'SmartCore', 'color': Colors.black},
    {'name': 'MaxiHome', 'color': Colors.grey[200]},
    {'name': 'EcoWatt', 'color': Colors.green[100]},
    {'name': 'PowerTech', 'color': Colors.blue[900]},
  ];

  void switchRole() {
    final MockDataService dataService = Get.find<MockDataService>();
    final user = dataService.currentUser.value;

    if (user != null) {
      // FOR TESTING: Bypassing onboarding
      // Get.toNamed(Routes.SELLER_DASHBOARD);

      // Original Logic
      if (!user.hasStore) {
        Get.toNamed(Routes.STORE_SETUP);
      } else {
        Get.toNamed(Routes.SELLER_VERIFICATION);
      }
    } else {
      Get.toNamed(Routes.LOGIN);
    }
  }

  // Dummy Sellers
  final sellers = [
    {'name': 'StyleMart', 'products': 3, 'image': ''},
    {'name': 'HomeHub', 'products': 12, 'image': ''},
  ];

  // Dummy Products for Exclusive Sale
  final exclusiveProducts = List.generate(4, (index) => index);
}
