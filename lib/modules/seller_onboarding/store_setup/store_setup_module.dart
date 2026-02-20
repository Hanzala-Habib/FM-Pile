import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../global_widgets/custom_text_field.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/values/app_dimens.dart';

class StoreSetupController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final storeNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final phoneController = TextEditingController();

  var isOnline = true.obs;

  final ImagePicker _picker = ImagePicker();
  var bannerImage = Rxn<XFile>();
  var logoImage = Rxn<XFile>(); // Added logo tracking as well

  Future<void> pickImage(bool isBanner) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (isBanner) {
        bannerImage.value = image;
      } else {
        logoImage.value = image;
      }
    }
  }

  @override
  void onClose() {
    storeNameController.dispose();
    descriptionController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  void submit() {
    if (formKey.currentState!.validate()) {
      // Proceed to verification
      Get.toNamed('/seller_verification');
    }
  }
}

class StoreSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StoreSetupController());
  }
}

class StoreSetupView extends GetView<StoreSetupController> {
  const StoreSetupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store Setup'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.paddingLarge),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Store Profile',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Banner Area
              GestureDetector(
                onTap: () => controller.pickImage(true),
                child: Obx(
                  () => Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      image: controller.bannerImage.value != null
                          ? DecorationImage(
                              image: FileImage(
                                File(controller.bannerImage.value!.path),
                              ),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: controller.bannerImage.value == null
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.add_photo_alternate,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                                Text(
                                  'Add Store Banner',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Logo Area (Overlapping or below, user asked for left side)
              // We'll place it slightly overlapping the banner for a modern look,
              // or just below as requested "adjust like upload logo is at left side"
              Row(
                children: [
                  GestureDetector(
                    onTap: () => controller.pickImage(false),
                    child: Obx(
                      () => Container(
                        height: 80,
                        width: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          image: controller.logoImage.value != null
                              ? DecorationImage(
                                  image: FileImage(
                                    File(controller.logoImage.value!.path),
                                  ),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: controller.logoImage.value == null
                            ? const Icon(
                                Icons.person,
                                size: 40,
                                color: Colors.grey,
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Store Logo',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Tap to upload',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Store Name',
                controller: controller.storeNameController,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              CustomTextField(
                label: 'Description',
                controller: controller.descriptionController,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),

              const SizedBox(height: 24),
              const Text(
                'Business Info',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Business Phone',
                controller: controller.phoneController,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Available Online',
                    style: TextStyle(fontSize: 16),
                  ),
                  Obx(
                    () => Switch(
                      value: controller.isOnline.value,
                      onChanged: (val) => controller.isOnline.value = val,
                      activeThumbColor: AppColors.primary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Next: Verification',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
