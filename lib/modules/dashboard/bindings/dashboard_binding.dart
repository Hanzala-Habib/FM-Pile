import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';
import '../../home/controllers/home_controller.dart';
import '../../category/controllers/category_controller.dart';
import '../../explore/controllers/explore_controller.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../user/controllers/user_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<CategoryController>(() => CategoryController());
    Get.lazyPut<ExploreController>(() => ExploreController());
    Get.lazyPut<CartController>(() => CartController());
    Get.lazyPut<UserController>(() => UserController());
  }
}
