import 'package:get/get.dart';
import '../data/models/error_response.dart';

class BaseController extends GetxController {
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  void showLoading() {
    isLoading.value = true;
    // Optional: Show dialog
    // Get.dialog(const Center(child: CircularProgressIndicator()), barrierDismissible: false);
  }

  void hideLoading() {
    isLoading.value = false;
    // Optional: Close dialog
    // if (Get.isDialogOpen ?? false) Get.back();
  }

  void handleError(dynamic error) {
    hideLoading();
    if (error is ErrorResponse) {
      errorMessage.value = error.message ?? 'Unknown';
      Get.snackbar('Error', errorMessage.value);
    } else {
      errorMessage.value = 'Something went wrong';
      Get.snackbar('Error', errorMessage.value);
    }
  }
}
