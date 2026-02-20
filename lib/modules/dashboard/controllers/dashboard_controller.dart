import 'package:get/get.dart';
import '../../../../app/data/services/mock_data_service.dart';

class DashboardController extends GetxController {
  var tabIndex = 0.obs;
  final MockDataService dataService = Get.find<MockDataService>();

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }
}
