// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';
import '../../modules/auth/bindings/auth_binding.dart';
import '../../modules/auth/views/login_view.dart';
import '../../modules/seller_onboarding/store_setup/store_setup_module.dart';
import '../../modules/seller_onboarding/verification/seller_verification_module.dart';
import '../../modules/seller_onboarding/subscription/seller_subscription_module.dart';
import '../../modules/seller_dashboard/seller_dashboard_module.dart';
import '../../modules/seller_settings/seller_settings_module.dart';
import '../../modules/welcome/bindings/welcome_binding.dart';
import '../../modules/welcome/views/welcome_view.dart';
import '../../modules/dashboard/bindings/dashboard_binding.dart';
import '../../modules/dashboard/views/dashboard_view.dart';
import '../../modules/product/product_list/views/product_list_view.dart';
import '../../modules/product/product_list/controllers/product_list_controller.dart';
import '../../modules/product/add_product/views/add_product_view.dart';
import '../../modules/product/add_product/controllers/add_product_controller.dart';
import '../../modules/chat/chat_detail/views/chat_detail_view.dart';
import '../../modules/chat/chat_detail/controllers/chat_detail_controller.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.WELCOME;
  static const HOME = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.WELCOME,
      page: () => const WelcomeView(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () =>
          const AuthView(), // Renamed LoginView to AuthView in my mind, but let's check file class name
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: Routes.STORE_SETUP,
      page: () => const StoreSetupView(),
      binding: StoreSetupBinding(),
    ),
    GetPage(
      name: Routes.SELLER_VERIFICATION,
      page: () => const SellerVerificationView(),
      binding: SellerVerificationBinding(),
    ),
    GetPage(
      name: Routes.SUBSCRIPTION_PLAN,
      page: () => const SellerSubscriptionView(),
      binding: SellerSubscriptionBinding(),
    ),
    GetPage(
      name: Routes.SELLER_DASHBOARD,
      page: () => const SellerDashboardView(),
      binding: SellerDashboardBinding(),
    ),
    GetPage(
      name: Routes.SELLER_SETTINGS,
      page: () => const SellerSettingsView(),
      binding: SellerSettingsBinding(),
    ),
    GetPage(
      name: '/products',
      page: () => const ProductListView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => ProductListController());
      }),
    ),
    GetPage(
      name: '/add-product',
      page: () => const AddProductView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => AddProductController());
      }),
    ),
    GetPage(
      name: Routes.CHAT_DETAIL,
      page: () => const ChatDetailView(),
      // binding: BindingsBuilder(() {
      // ChatDetailController is put in the view because it needs arguments
      //}),
    ),
  ];
}
