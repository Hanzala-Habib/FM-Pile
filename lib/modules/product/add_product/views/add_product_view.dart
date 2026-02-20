import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/values/app_dimens.dart';
import '../../../../global_widgets/custom_text_field.dart';
import '../controllers/add_product_controller.dart';

class AddProductView extends GetView<AddProductController> {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: controller.saveProduct,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.paddingLarge),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Basic Info
              _buildSectionTitle('Basic Information'),
              CustomTextField(
                label: 'Product Name',
                controller: controller.nameController,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Description',
                controller: controller.descriptionController,
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: controller.categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) => controller.selectedCategory.value = val!,
              ),

              const SizedBox(height: 24),

              // 2. Images
              _buildSectionTitle('Images'),
              const SizedBox(height: 8),
              SizedBox(
                height: 100,
                child: Obx(
                  () => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.selectedImages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == controller.selectedImages.length) {
                        return GestureDetector(
                          onTap: controller.pickImages,
                          child: Container(
                            width: 100,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: const Icon(
                              Icons.add_a_photo,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      }
                      return Stack(
                        children: [
                          Container(
                            width: 100,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: FileImage(
                                  File(controller.selectedImages[index].path),
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: GestureDetector(
                              onTap: () => controller.removeImage(index),
                              child: const CircleAvatar(
                                radius: 10,
                                backgroundColor: Colors.red,
                                child: Icon(
                                  Icons.close,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 3. Variants
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSectionTitle('Variants'),
                  TextButton.icon(
                    onPressed: controller.addVariant,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Variant'),
                  ),
                ],
              ),
              Obx(
                () => ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.variants.length,
                  itemBuilder: (context, index) {
                    final variant = controller.variants[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Variant #${index + 1}',
                                  style: AppTextStyles.bodyText1.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (controller.variants.length > 1)
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        controller.removeVariant(index),
                                  ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    decoration: const InputDecoration(
                                      labelText: 'Size',
                                    ),
                                    onChanged: (v) => variant.size = v,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextFormField(
                                    decoration: const InputDecoration(
                                      labelText: 'Color',
                                    ),
                                    onChanged: (v) => variant.color = v,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    decoration: const InputDecoration(
                                      labelText: 'Price',
                                    ),
                                    keyboardType: TextInputType.number,
                                    onChanged: (v) => variant.price =
                                        double.tryParse(v) ?? 0.0,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextFormField(
                                    decoration: const InputDecoration(
                                      labelText: 'Stock',
                                    ),
                                    keyboardType: TextInputType.number,
                                    onChanged: (v) =>
                                        variant.stock = int.tryParse(v) ?? 0,
                                  ),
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

              const SizedBox(height: 24),

              // 4. Additional Info
              _buildSectionTitle('Additional Details'),
              CustomTextField(
                label: 'Tags (comma separated)',
                controller: controller.tagsController,
                hintText: 'e.g., Summer, Vintage, Denim',
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Stock Quantity (Informational)',
                controller: controller.stockQuantityController,
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),

              const SizedBox(height: 24),

              // 5. Status & Visibility
              _buildSectionTitle('Status & Visibility'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Active Listing', style: AppTextStyles.bodyText1),
                  Obx(
                    () => Switch(
                      value: controller.isActive.value,
                      onChanged: (val) => controller.isActive.value = val,
                      activeTrackColor: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Save as Draft', style: AppTextStyles.bodyText1),
                  Obx(
                    () => Switch(
                      value: controller.isDraft.value,
                      onChanged: (val) => controller.isDraft.value = val,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Pause Listing', style: AppTextStyles.bodyText1),
                  Obx(
                    () => Switch(
                      value: controller.isPaused.value,
                      onChanged: (val) => controller.isPaused.value = val,
                      activeTrackColor: Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: AppTextStyles.sectionTitle);
  }
}
