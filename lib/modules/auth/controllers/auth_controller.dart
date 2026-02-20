import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/modules/base_controller.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/data/services/mock_data_service.dart';

class AuthController extends BaseController {
  // final AuthRepository _repository;
  // AuthController(this._repository);
  AuthController();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Sign Up Controllers
  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController signUpEmailController = TextEditingController();
  final TextEditingController signUpPasswordController =
      TextEditingController();

  // var isLoading = false.obs; // Inherited from BaseController
  var selectedRole = 'Buyer'.obs;
  final List<String> roles = ['Buyer', 'Seller', 'Both'];

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    signUpEmailController.dispose();
    signUpPasswordController.dispose();
    super.onClose();
  }

  final MockDataService _dataService = Get.find<MockDataService>();

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      showLoading();
      try {
        final success = await _dataService.login(
          emailController.text,
          passwordController.text,
        );
        if (success) {
          Get.offAllNamed(Routes.HOME);
          Get.snackbar('Success', 'Logged in successfully');
        } else {
          Get.snackbar('Error', 'Login failed');
        }
      } catch (e) {
        handleError(e);
      } finally {
        hideLoading();
      }
    }
  }

  void signUp() async {
    if (signUpFormKey.currentState!.validate()) {
      isLoading.value = true;
      try {
        // Mock Sign Up via Login for now (simplification)
        await _dataService.login(
          signUpEmailController.text,
          signUpPasswordController.text,
        );
        Get.offAllNamed(Routes.HOME);
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }
}
