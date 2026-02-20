import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/category_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class CategoryView extends GetView<CategoryController> {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 16),
          Icon(Icons.mic, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: Row(
        children: [
          // Sidebar
          SizedBox(
            width: 100,
            child: ListView.builder(
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                return Obx(() {
                  final isSelected =
                      controller.selectedCategoryIndex.value == index;
                  return GestureDetector(
                    onTap: () => controller.selectCategory(index),
                    child: Container(
                      color: isSelected ? Colors.white : Colors.grey[100],
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 8,
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[300], // Placeholder image
                              image: null, // Add category image here
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            controller.categories[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              color: isSelected ? Colors.black : Colors.black54,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          if (isSelected)
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                height: 20,
                                width: 3,
                                color: AppColors.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                });
              },
            ),
          ),

          // Main Content
          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bottoms wear',
                    style: AppTextStyles.headline1.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      children: [
                        _buildSubCategoryItem('Jeans'),
                        _buildSubCategoryItem('Skirts'),
                        _buildSubCategoryItem('Pants'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubCategoryItem(String title) {
    return Column(
      children: [
        Expanded(
          child: Container(
            color: Colors.grey[200], // Placeholder
          ),
        ),
        const SizedBox(height: 8),
        Text(title),
      ],
    );
  }
}
