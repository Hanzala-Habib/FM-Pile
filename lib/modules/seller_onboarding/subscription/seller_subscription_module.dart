import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/values/app_dimens.dart';

class SellerSubscriptionController extends GetxController {
  final packages = [
    {
      'name': 'Basic',
      'price': '\$0',
      'period': '/month',
      'color': Colors.grey,
      'features': ['10 Listings', 'Basic Analytics', 'Standard Support'],
      'limit': 10,
    },
    {
      'name': 'Standard',
      'price': '\$29',
      'period': '/month',
      'color': Colors.blue,
      'features': [
        '50 Listings',
        'Advanced Analytics',
        'Priority Support',
        'Featured Listings',
      ],
      'limit': 50,
    },
    {
      'name': 'Premium',
      'price': '\$99',
      'period': '/month',
      'color': Colors.purple,
      'features': [
        'Unlimited Listings',
        'Real-time Analytics',
        '24/7 Dedicated Support',
        'Top Placement',
      ],
      'limit': 9999,
    },
  ];

  var selectedIndex = 1.obs; // Default to Standard
  var isActivating = false.obs;

  void selectPackage(int index) {
    selectedIndex.value = index;
  }

  Future<void> activateSubscription() async {
    isActivating.value = true;
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    isActivating.value = false;

    Get.snackbar(
      'Success',
      'Subscription Activated Successfully!',
      backgroundColor: Colors.green.withValues(alpha: 0.1),
      colorText: Colors.green,
    );

    // Navigate to Seller Dashboard
    Get.offAllNamed('/seller_dashboard');
  }
}

class SellerSubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SellerSubscriptionController());
  }
}

class SellerSubscriptionView extends GetView<SellerSubscriptionController> {
  const SellerSubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Subscription'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppDimens.paddingLarge),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Obx(
          () => SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: controller.isActivating.value
                  ? null
                  : controller.activateSubscription,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: controller.isActivating.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Activate & Start Listing',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppDimens.paddingLarge),
        itemCount: controller.packages.length,
        itemBuilder: (context, index) {
          final pkg = controller.packages[index];
          return Obx(
            () => GestureDetector(
              onTap: () => controller.selectPackage(index),
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: controller.selectedIndex.value == index
                        ? AppColors.primary
                        : Colors.grey.withValues(alpha: 0.2),
                    width: controller.selectedIndex.value == index ? 2 : 1,
                  ),
                  boxShadow: [
                    if (controller.selectedIndex.value == index)
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          pkg['name'] as String,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: pkg['name'] == 'Premium'
                                ? Colors.purple
                                : Colors.black,
                          ),
                        ),
                        if (controller.selectedIndex.value == index)
                          const Icon(
                            Icons.check_circle,
                            color: AppColors.primary,
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: pkg['price'] as String,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: pkg['period'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 16),
                    ...(pkg['features'] as List<String>).map(
                      (feature) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check,
                              size: 16,
                              color: Colors.green[600],
                            ),
                            const SizedBox(width: 8),
                            Text(feature, style: const TextStyle(fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
