import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/values/app_assets.dart';

class WelcomeController extends GetxController {
  final CarouselController carouselController =
      CarouselController(); // If using older version
  // Or just use index logic if needed, but carousel_slider handles mostly internal.

  // List of images
  final List<String> imgList = [
    AppAssets.welcomeFashion,
    AppAssets.welcomeSneakers,
    AppAssets.welcomeAccessories,
  ];

  var current = 0.obs;

  void onPageChanged(int index) {
    current.value = index;
  }
}
