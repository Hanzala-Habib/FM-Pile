import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../app/data/services/mock_data_service.dart';

class Variant {
  String size;
  String color;
  double price;
  int stock;

  Variant({this.size = '', this.color = '', this.price = 0.0, this.stock = 0});
}

class AddProductController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Basic Info
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final basePriceController = TextEditingController();

  // Category
  var selectedCategory = ''.obs;
  final categories = ['Clothing', 'Shoes', 'Accessories', 'Bags'];

  // Images
  var selectedImages = <XFile>[].obs;
  final ImagePicker _picker = ImagePicker();

  // New Fields
  final tagsController = TextEditingController();
  final stockQuantityController =
      TextEditingController(); // Informational stock
  var isDraft = false.obs;

  // Variants
  var variants = <Variant>[].obs;

  // Status
  var isActive = true.obs;
  var isPaused = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Add one default variant
    addVariant();
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    basePriceController.dispose();
    tagsController.dispose();
    stockQuantityController.dispose();
    super.onClose();
  }

  // Image Picking
  Future<void> pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      selectedImages.addAll(images);
    }
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
  }

  // Variant Management
  void addVariant() {
    variants.add(Variant());
  }

  void removeVariant(int index) {
    variants.removeAt(index);
  }

  void saveProduct() {
    if (formKey.currentState!.validate()) {
      if (selectedImages.isEmpty) {
        Get.snackbar('Required', 'Please select at least one image');
        return;
      }

      final mockService = Get.find<MockDataService>();

      final newProduct = MockProduct(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: nameController.text,
        description: descriptionController.text,
        price: double.tryParse(basePriceController.text) ?? 0.0,
        stock: variants.isNotEmpty
            ? variants.fold(0, (sum, v) => sum + v.stock)
            : 0,
        image: selectedImages.first.path, // Use local path for now
        category: selectedCategory.value,
        isActive: isActive.value,
        tags: tagsController.text.isNotEmpty
            ? tagsController.text.split(',').map((e) => e.trim()).toList()
            : [],
        quantity: int.tryParse(stockQuantityController.text) ?? 1,
        isDraft: isDraft.value,
        isPaused: isPaused.value,
        aiQualityScore: 90.0, // Mock score for now
      );

      mockService.addProduct(newProduct);

      Get.snackbar('Success', 'Product Saved Successfully');
      Get.back();
    }
  }
}
