import 'package:get/get.dart';

class CategoryController extends GetxController {
  var selectedCategoryIndex = 0.obs;

  final categories = ['Electronics', 'Men', 'Women', 'Kids', 'Home'];

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }
}
