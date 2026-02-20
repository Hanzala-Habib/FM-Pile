import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'core/theme/app_theme.dart';
import 'core/values/app_strings.dart';

import 'package:get_storage/get_storage.dart';
import 'app/data/services/mock_data_service.dart';

void main() async {
  await GetStorage.init();
  Get.put(MockDataService());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final mockService = Get.find<MockDataService>();
    final initialRoute = mockService.currentUser.value != null
        ? AppPages
              .HOME // Use HOME as dashboard route
        : AppPages.INITIAL;

    return GetMaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    );
  }
}
