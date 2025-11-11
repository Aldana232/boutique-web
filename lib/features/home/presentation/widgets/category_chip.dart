import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/routes/app_routes.dart';
import 'package:boutique_app/core/models/category.dart';

class CategoryChip extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final Function(Category) onTap;

  const CategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap(category);
      },
      onLongPress: () {
        HapticFeedback.mediumImpact();
        context.push('${AppRoutes.catalog}?categoryId=${category.id}');
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(right: AppSizes.spaceM),
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.paddingM,
          vertical: AppSizes.paddingS,
        ),
        decoration: BoxDecoration(
          color: isSelected 
            ? AppColors.primaryColor
            : AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(AppSizes.radiusXL),
          border: Border.all(
            color: isSelected 
              ? AppColors.primaryColor
              : AppColors.dividerColor,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppColors.primaryColor.withValues(alpha: 0.3),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 2),
            ),
          ] : [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getIconFromName(category.iconName),
              size: AppSizes.iconS,
              color: isSelected 
                ? AppColors.textOnPrimary
                : AppColors.primaryColor,
            ),
            SizedBox(width: AppSizes.spaceXS),
            Text(
              category.name,
              style: TextStyle(
                color: isSelected 
                  ? AppColors.textOnPrimary
                  : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconFromName(String iconName) {
    switch (iconName) {
      case 'dress':
        return PhosphorIcons.dress(PhosphorIconsStyle.regular);
      case 'tshirt':
        return PhosphorIcons.tShirt(PhosphorIconsStyle.regular);
      case 'pants':
        return PhosphorIcons.pants(PhosphorIconsStyle.regular);
      case 'handbag':
        return PhosphorIcons.handbag(PhosphorIconsStyle.regular);
      case 'grid_four':
        return PhosphorIcons.gridFour(PhosphorIconsStyle.regular);
      default:
        return PhosphorIcons.dress(PhosphorIconsStyle.regular);
    }
  }
}