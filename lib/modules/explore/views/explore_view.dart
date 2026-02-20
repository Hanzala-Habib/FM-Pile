import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/explore_controller.dart';
import '../../../global_widgets/store_card.dart';
import '../../../global_widgets/product_card.dart';
import '../../../core/values/app_dimens.dart';
import '../../../core/theme/app_colors.dart';

class ExploreView extends GetView<ExploreController> {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: DefaultTabController(
        length: 2,
        child: Padding(
          padding: const EdgeInsets.only(top: 40.0, right: 8, left: 8),
          child: Column(
            children: [
              Container(
                height: 48,
                width: 400,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    const Icon(Icons.search, color: Colors.grey),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Search Products',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    const Icon(Icons.mic, color: Colors.grey),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
              const TabBar(
                labelColor: AppColors.primary,
                unselectedLabelColor: Colors.black54,
                indicatorColor: AppColors.primary,
                indicatorWeight: 3,
                labelStyle: TextStyle(fontWeight: FontWeight.bold),
                tabs: [
                  Tab(text: 'Products'),
                  Tab(text: 'Sellers'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // 1. Products Tab
                    GridView.builder(
                      padding: const EdgeInsets.all(AppDimens.paddingMedium),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                          ),
                      itemCount: controller.products.length,
                      itemBuilder: (context, index) {
                        return ProductCard(
                          title: 'Adidas',
                          price: '\$2000',
                          image: '',
                          // Assuming ProductCard can accept data, but for now using its default implementation
                          // modifying it to accept arguments if needed, or just dummy
                        );
                      },
                    ),

                    // 2. Sellers Tab
                    GridView.builder(
                      padding: const EdgeInsets.all(AppDimens.paddingMedium),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.8,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                          ),
                      itemCount: controller.sellers.length,
                      itemBuilder: (context, index) {
                        final seller = controller.sellers[index];
                        return StoreCard(
                          storeName: seller['name'] as String,
                          productCount: seller['products'] as String,
                          image: seller['image'] as String,
                          backgroundColor: Color(seller['bg'] as int),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
