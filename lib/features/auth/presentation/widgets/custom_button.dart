import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? icon;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null && !isLoading;
    
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? AppSizes.buttonHeightL,
      child: isOutlined
        ? OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: textColor ?? AppColors.primaryColor,
              side: BorderSide(
                color: isEnabled 
                  ? (textColor ?? AppColors.primaryColor)
                  : AppColors.textSecondary,
                width: 2.0,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
              backgroundColor: Colors.transparent,
            ),
            onPressed: isEnabled 
              ? () {
                  HapticFeedback.lightImpact();
                  onPressed!();
                }
              : null,
            icon: isLoading
              ? SizedBox(
                  width: AppSizes.iconM,
                  height: AppSizes.iconM,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.0,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      textColor ?? AppColors.primaryColor,
                    ),
                  ),
                )
              : (icon ?? const SizedBox.shrink()),
            label: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: isEnabled 
                  ? (textColor ?? AppColors.primaryColor)
                  : AppColors.textSecondary,
              ),
            ),
          )
        : ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: isEnabled 
                ? (backgroundColor ?? AppColors.primaryColor)
                : AppColors.textSecondary.withValues(alpha: 0.3),
              foregroundColor: textColor ?? AppColors.textOnPrimary,
              elevation: isEnabled ? 8 : 0,
              shadowColor: (backgroundColor ?? AppColors.primaryColor).withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
            ),
            onPressed: isEnabled 
              ? () {
                  HapticFeedback.lightImpact();
                  onPressed!();
                }
              : null,
            icon: isLoading
              ? SizedBox(
                  width: AppSizes.iconM,
                  height: AppSizes.iconM,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.0,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      textColor ?? AppColors.textOnPrimary,
                    ),
                  ),
                )
              : (icon ?? const SizedBox.shrink()),
            label: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: isEnabled 
                  ? (textColor ?? AppColors.textOnPrimary)
                  : AppColors.textSecondary,
              ),
            ),
          ),
    );
  }
}