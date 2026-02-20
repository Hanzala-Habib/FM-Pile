import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../core/theme/app_colors.dart';
import '../../../core/values/app_dimens.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../app/routes/app_routes.dart';

class SellerVerificationController extends GetxController {
  var selectedDocType = 'Government ID'.obs;
  var verificationState = 'Pending'.obs; // Pending, Approved, Rejected
  final docTypes = [
    'Government ID',
    'Passport',
    'Residency Permit',
    'National ID',
  ];

  final ImagePicker _picker = ImagePicker();
  var frontImage = Rxn<XFile>();
  var backImage = Rxn<XFile>();
  var selfieImage = Rxn<XFile>();

  Future<void> pickImage(String type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (type == 'front') {
        frontImage.value = image;
      } else if (type == 'back') {
        backImage.value = image;
      } else if (type == 'selfie') {
        selfieImage.value = image;
      }
    }
  }

  var isSubmitting = false.obs;

  bool get isValid =>
      frontImage.value != null &&
      backImage.value != null &&
      selfieImage.value != null;

  Future<void> submitVerification() async {
    if (!isValid) {
      Get.snackbar(
        'Required',
        'Please upload all required documents (Front, Back, and Selfie)',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withValues(alpha: 0.1),
        colorText: Colors.red,
      );
      return;
    }

    isSubmitting.value = true;

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    isSubmitting.value = false;

    // Instead of snackbar and navigation, set state to Approved
    verificationState.value = 'Approved';
  }

  void startListing() {
    Get.offAllNamed(Routes.SUBSCRIPTION_PLAN);
  }
}

class SellerVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SellerVerificationController());
  }
}

class SellerVerificationView extends GetView<SellerVerificationController> {
  const SellerVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seller Verification'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      bottomNavigationBar: Obx(
        () => controller.verificationState.value == 'Approved'
            ? const SizedBox.shrink()
            : Container(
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
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:
                        controller.isValid && !controller.isSubmitting.value
                        ? controller.submitVerification
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      disabledBackgroundColor: AppColors.primary.withValues(
                        alpha: 0.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: controller.isSubmitting.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'Submit for Review',
                            style: AppTextStyles.button,
                          ),
                  ),
                ),
              ),
      ),
      body: Obx(() {
        if (controller.verificationState.value == 'Approved') {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 60,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Profile Approved!',
                    style: AppTextStyles.headline1,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Your seller profile has been verified. You can now start listing your products.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.startListing,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Start Listing',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimens.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '4.1 Seller Identity Verification',
                style: AppTextStyles.sectionTitle,
              ),
              const SizedBox(height: 8),
              Text(
                'Before publishing listings, sellers must complete verification.',
                style: AppTextStyles.subtitle,
              ),
              const SizedBox(height: 24),

              Text('Select Document Type', style: AppTextStyles.title),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                // Using initialValue as value is deprecated in this version, relying on Obx rebuilds
                initialValue: controller.selectedDocType.value,
                items: controller.docTypes
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => controller.selectedDocType.value = val!,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                ),
              ),

              const SizedBox(height: 24),
              Text('1. Upload Document', style: AppTextStyles.title),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildUploadButton('Front Side', 'front')),
                  const SizedBox(width: 16),
                  Expanded(child: _buildUploadButton('Back Side', 'back')),
                ],
              ),

              const SizedBox(height: 24),
              Text('2. Live Selfie', style: AppTextStyles.title),
              const SizedBox(height: 12),
              _buildUploadButton('Take Selfie', 'selfie'),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildUploadButton(String label, String type) {
    return GestureDetector(
      onTap: () => controller.pickImage(type),
      child: Obx(() {
        XFile? image;
        if (type == 'front') {
          image = controller.frontImage.value;
        } else if (type == 'back') {
          image = controller.backImage.value;
        } else if (type == 'selfie') {
          image = controller.selfieImage.value;
        }

        return Container(
          height: 100,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
            image: image != null
                ? DecorationImage(
                    image: FileImage(File(image.path)),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: image == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.upload_file, color: Colors.grey),
                    const SizedBox(height: 4),
                    Text(label, style: const TextStyle(color: Colors.grey)),
                  ],
                )
              : null,
        );
      }),
    );
  }
}
