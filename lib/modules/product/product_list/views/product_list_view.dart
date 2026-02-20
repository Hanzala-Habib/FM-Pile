import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/values/app_dimens.dart';
import '../controllers/product_list_controller.dart';

class ProductListView extends GetView<ProductListController> {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Products'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to Add Product
          Get.toNamed('/add-product');
        },
        label: const Text('Add Product'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.primary,
      ),
      body: Obx(
        () => ListView.separated(
          padding: const EdgeInsets.all(AppDimens.paddingMedium),
          itemCount: controller.products.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    // Image Placeholder
                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                        image: product.image.isNotEmpty
                            ? DecorationImage(
                                image: AssetImage(product.image),
                                fit: BoxFit.cover,
                                onError:
                                    (
                                      error,
                                      stackTrace,
                                    ) {}, // Handle missing asset
                              )
                            : null,
                      ),
                      child: product.image.isEmpty
                          ? const Icon(Icons.image, color: Colors.grey)
                          : null,
                    ),
                    const SizedBox(width: 16),
                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name, style: AppTextStyles.title),
                          const SizedBox(height: 4),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: AppTextStyles.price,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Stock: ${product.stock}',
                            style: AppTextStyles.subtitle.copyWith(
                              color: product.stock > 0
                                  ? Colors.grey[600]
                                  : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Actions
                    Column(
                      children: [
                        if (product.isDraft)
                          _buildStatusChip('Draft', Colors.grey)
                        else if (product.isPaused)
                          _buildStatusChip('Paused', Colors.orange)
                        else if (product.isActive)
                          _buildStatusChip('Active', Colors.green)
                        else
                          _buildStatusChip('Inactive', Colors.red),
                        const SizedBox(height: 8),
                        Switch(
                          value: product.isActive,
                          onChanged: (val) =>
                              controller.toggleStatus(product.id),
                          activeColor: AppColors.primary,
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, size: 20),
                          onPressed: () {
                            // Navigate to Edit
                          },
                          color: Colors.grey[600],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatusChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color, width: 0.5),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
