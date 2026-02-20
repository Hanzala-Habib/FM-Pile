import 'package:get/get.dart';

class ExploreController extends GetxController {
  // Dummy Sellers
  final sellers = [
    {
      'name': 'Blacksmith',
      'products': '0',
      'image': '',
      'bg': 0xFFFCE4EC,
    }, // Pink[50]
    {
      'name': 'Big Cart',
      'products': '0',
      'image': '',
      'bg': 0xFFF5F5F5,
    }, // Grey[100]
    {
      'name': 'Havenly',
      'products': '54',
      'image': '',
      'bg': 0xFFFFF3E0,
    }, // Orange[50]
    {
      'name': 'Little Wonders',
      'products': '0',
      'image': '',
      'bg': 0xFFFFFDE7,
    }, // Yellow[50]
  ];

  // Dummy Products
  final products = List.generate(
    6,
    (index) => {
      'name': 'Product $index',
      'price': '\$${(index + 1) * 25}',
      'brand': 'Brand $index',
    },
  );
}
