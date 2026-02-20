import 'package:get/get.dart';
import '../../../../app/data/services/mock_data_service.dart';

class ProductListController extends GetxController {
  final MockDataService _dataService = Get.find<MockDataService>();

  // Expose the products from the service directly
  RxList<MockProduct> get products => _dataService.products;

  void toggleStatus(String id) {
    _dataService.toggleProductStatus(id);
    Get.snackbar(
      'Status Updated',
      'Product status updated',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  void deleteProduct(String id) {
    _dataService.deleteProduct(id);
    Get.snackbar('Deleted', 'Product removed successfully');
  }
}
