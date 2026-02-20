import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';
import '../../../core/theme/app_colors.dart';

class UserView extends GetView<UserController> {
  const UserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey[50], // Light grey background for the overlapping effect
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Custom Header with Red Background
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                20,
                50,
                20,
                80,
              ), // Extra bottom padding for overlap
              decoration: const BoxDecoration(
                color: Color(0xFFC2185B), // Deep Pink/Red color
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'My Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'hanzala Habib',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'imhanzala444@gmail.com',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Floating Action Card
            Transform.translate(
              offset: const Offset(0, -40), // Move up to overlap
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildQuickAction(
                        Icons.receipt_long_outlined,
                        'My Order',
                      ),
                      _buildQuickAction(Icons.local_offer_outlined, 'Coupons'),
                      _buildQuickAction(Icons.location_on_outlined, 'Address'),
                    ],
                  ),
                ),
              ),
            ),

            // Main Content List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Account'),
                  const SizedBox(height: 16),
                  _buildProfileOption(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'Wallet',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.receipt_long_outlined,
                    label: 'Transaction',
                    onTap: () {},
                  ),

                  const SizedBox(height: 24),
                  _buildSectionHeader('Settings'),
                  const SizedBox(height: 16),
                  _buildProfileOption(
                    icon: Icons.translate,
                    label: 'Change Language',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.settings_outlined,
                    label: 'Settings',
                    onTap: () {},
                  ),

                  const SizedBox(height: 24),
                  _buildSectionHeader('Support & Information'),
                  const SizedBox(height: 16),
                  _buildProfileOption(
                    icon: Icons.headset_mic_outlined,
                    label: 'Customer Support',
                    onTap: () {},
                  ),
                  // ... rest of the existing list items will be preserved/re-added below if I select correctly
                  _buildProfileOption(
                    icon: Icons.phone_outlined,
                    label: 'Contact Us',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.help_outline,
                    label: "FAQ's",
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.info_outline,
                    label: 'About Us',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.privacy_tip_outlined,
                    label: 'Terms and Policies',
                    onTap: () {},
                  ),
                  const SizedBox(height: 24),
                  _buildSectionHeader('More'),
                  const SizedBox(height: 16),
                  _buildProfileOption(
                    icon: Icons.monetization_on_outlined,
                    label: 'Refer & Earn',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.star_border,
                    label: 'Rate Us',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.share_outlined,
                    label: 'Share App',
                    onTap: () {},
                  ),
                  _buildProfileOption(
                    icon: Icons.logout,
                    label: 'Logout',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFFCE4EC), // Light Pink background
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: AppColors.primary, // Dark Pink/Red icon color
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black54),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFFCE4EC), // Light Pink
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
