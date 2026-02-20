import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/values/app_dimens.dart';

class StoreCard extends StatelessWidget {
  final String storeName;
  final String productCount;
  final String image;
  final Color? backgroundColor;

  const StoreCard({
    super.key,
    required this.storeName,
    required this.productCount,
    required this.image,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(AppDimens.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.store, size: 40, color: AppColors.primary), // Dummy Icon
          const SizedBox(height: AppDimens.marginSmall),
          Text(
            storeName,
            style: AppTextStyles.bodyText1.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '$productCount Products',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: AppDimens.marginSmall),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      AppColors.primary, // Using primary color for consistency
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 0,
                  ), // Compact button
                ),
                child: const Text(
                  'View Store',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
