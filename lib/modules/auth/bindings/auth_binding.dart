import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../repositories/auth_repository.dart';
import '../../../app/data/providers/base_client.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BaseClient>(() => BaseClient());
    Get.lazyPut<AuthRepository>(() => AuthRepository(Get.find()));
    Get.put<AuthController>(AuthController());
  }
}
