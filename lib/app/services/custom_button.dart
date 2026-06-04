import 'package:flutter/material.dart';

import 'colors.dart';
import 'responsive_size.dart';
import 'text_style_util.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    this.onTap,
    this.enabled = true,
    this.backgroundColor,
    this.textColor,
  });

  final String title;
  final VoidCallback? onTap;
  final bool enabled;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final isEnabled = enabled && onTap != null;

    return InkWell(
      onTap: isEnabled ? onTap : null,
      borderRadius: BorderRadius.circular(14.kh),
      child: Container(
        width: double.infinity,
        height: 52.kh,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isEnabled ? backgroundColor ?? AppColors.primary : AppColors.border,
          borderRadius: BorderRadius.circular(14.kh),
        ),
        child: Text(
          title,
          style: TextStyleUtil.semiBold(
            fontSize: 13.5.ksp,
            color: isEnabled ? textColor ?? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
