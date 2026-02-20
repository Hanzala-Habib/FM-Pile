import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/values/app_dimens.dart';
import '../../app/data/services/mock_data_service.dart';

class SellerSettingsController extends GetxController {
  final mockService = Get.find<MockDataService>();

  var zelleController = TextEditingController();
  var paypalController = TextEditingController();
  var cashAppController = TextEditingController();
  var checkoutUrlController = TextEditingController();

  var isPaymentAddonActive = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Sync with mock data
    isPaymentAddonActive.value =
        mockService.currentUser.value?.hasPaymentAddon ?? false;
  }

  @override
  void onClose() {
    zelleController.dispose();
    paypalController.dispose();
    cashAppController.dispose();
    checkoutUrlController.dispose();
    super.onClose();
  }

  void activateAddon() async {
    // Simulate payment
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    await Future.delayed(const Duration(seconds: 2));
    Get.back();

    // Update Mock User
    if (mockService.currentUser.value != null) {
      final user = mockService.currentUser.value!;
      mockService.currentUser.value = MockUser(
        id: user.id,
        name: user.name,
        email: user.email,
        role: user.role,
        hasStore: user.hasStore,
        hasPaymentAddon: true,
      );
      mockService.currentUser.refresh(); // Trigger Obx
      isPaymentAddonActive.value = true;
      Get.snackbar('Success', 'External Payment Add-on Activated!');
    }
  }

  void saveSettings() {
    Get.snackbar('Saved', 'Payment settings updated successfully');
  }
}

class SellerSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SellerSettingsController());
  }
}

class SellerSettingsView extends GetView<SellerSettingsController> {
  const SellerSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Obx(
        () => SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimens.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('External Payment Methods'),
              const SizedBox(height: 8),
              if (!controller.isPaymentAddonActive.value)
                _buildUpsellCard()
              else
                _buildPaymentForm(),

              const SizedBox(height: 32),
              _buildSectionTitle('General'),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Language'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Notifications'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildUpsellCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(Icons.lock, size: 40, color: Colors.white),
          const SizedBox(height: 12),
          const Text(
            'Unlock External Payments',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Accept payments directly via Zelle, PayPal, CashApp, or your own checkout link. Keep 100% of your sales!',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: controller.activateAddon,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text('Activate for \$4.99/mo'),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentForm() {
    return Column(
      children: [
        _buildTextField(
          'Zelle Handle',
          controller.zelleController,
          'e.g. user@zelle.com',
        ),
        const SizedBox(height: 12),
        _buildTextField(
          'PayPal Link/Email',
          controller.paypalController,
          'paypal.me/user',
        ),
        const SizedBox(height: 12),
        _buildTextField(
          'CashApp Tag',
          controller.cashAppController,
          '\$Cashtag',
        ),
        const SizedBox(height: 12),
        _buildTextField(
          'Custom Checkout URL',
          controller.checkoutUrlController,
          'https://myshop.com/checkout',
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: controller.saveSettings,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Save Settings'),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController ctrl,
    String hint,
  ) {
    return TextField(
      controller: ctrl,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
