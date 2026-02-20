import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../../../core/theme/app_colors.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Cart',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w500, // Matching screen shot header weight
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle:
            false, // Align left as per screenshot roughly (or standard Android left)
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Illustration Placeholder
              // Simulating the pink blob and phone with a Stack or Container
              SizedBox(
                height: 300,
                width: 300,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Blob background
                    Container(
                      height: 250,
                      width: 250,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCE4EC), // Pink 50
                        shape: BoxShape.circle,
                      ),
                    ),
                    // Icon representing the "Add to Cart" illustration
                    Icon(
                      Icons.add_shopping_cart_rounded,
                      size: 120,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Your cart is empty. Discover amazing products and start adding them!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
