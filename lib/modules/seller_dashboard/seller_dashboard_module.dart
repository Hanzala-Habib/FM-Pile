import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../product/product_list/views/product_list_view.dart';
import '../product/product_list/controllers/product_list_controller.dart';
import '../chat/chat_list/views/chat_list_view.dart';
import '../seller_settings/seller_settings_module.dart';
import 'views/seller_home_view.dart';

class SellerDashboardController extends GetxController {
  var tabIndex = 0.obs;

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }
}

class SellerDashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SellerDashboardController());
    Get.lazyPut(() => ProductListController());
    Get.lazyPut(() => SellerSettingsController());
  }
}

class SellerDashboardView extends GetView<SellerDashboardController> {
  const SellerDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.tabIndex.value,
          children: [
            const SellerHomeView(), // Dashboard
            const ProductListView(), // Listings
            const ChatListView(), // Messages
            const Center(child: Text('Analytics')), // Placeholder
            const SellerSettingsView(), // Settings
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          onTap: controller.changeTabIndex,
          currentIndex: controller.tabIndex.value,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.list_alt),
              label: 'Listings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined),
              label: 'Messages',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_outlined),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("John Doe"),
              accountEmail: Text("john.doe@example.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text("JD", style: TextStyle(fontSize: 40.0)),
              ),
              decoration: BoxDecoration(color: AppColors.primary),
            ),
            ListTile(
              leading: const Icon(Icons.store),
              title: const Text('Store Profile'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.verified),
              title: const Text('Verification'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.subscriptions),
              title: const Text('Subscription'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.extension),
              title: const Text('Add-ons'),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Exit Seller Mode'),
              onTap: () {
                Get.offAllNamed('/home'); // Back to Buyer Mode
              },
            ),
          ],
        ),
      ),
    );
  }
}
