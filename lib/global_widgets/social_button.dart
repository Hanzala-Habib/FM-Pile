import 'package:flutter/material.dart';
import '../core/theme/app_text_styles.dart';
import '../core/values/app_dimens.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final String? iconPath; // Could be asset path if we had icons
  final IconData? iconData; // Fallback
  final Color? color;
  final Color? textColor;
  final VoidCallback onPressed;

  const SocialButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.iconPath,
    this.iconData,
    this.color = Colors.white,
    this.textColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: AppDimens.marginSmall),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          side: const BorderSide(color: Colors.grey, width: 0.5),
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        icon: iconData != null
            ? Icon(iconData, size: 24)
            : const SizedBox.shrink(),
        label: Text(
          text,
          style: AppTextStyles.bodyText1.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
