import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: AppColors.shadowColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen del producto
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppSizes.radiusM),
                  ),
                  color: AppColors.surfaceColor,
                ),
                child: Stack(
                  children: [
                    // Placeholder de imagen
                    Center(
                      child: Icon(
                        _getCategoryIcon(),
                        size: 60,
                        color: AppColors.primaryColor.withValues(alpha: 0.6),
                      ),
                    ),
                    
                    // Badge de descuento
                    if (product.hasDiscount)
                      Positioned(
                        top: AppSizes.paddingS,
                        left: AppSizes.paddingS,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingS,
                            vertical: AppSizes.paddingXS,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorColor,
                            borderRadius: BorderRadius.circular(AppSizes.radiusS),
                          ),
                          child: Text(
                            '-${product.discountPercentage.toStringAsFixed(0)}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    
                    // Badge de stock
                    if (!product.inStock)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(AppSizes.radiusM),
                            ),
                            color: Colors.black54,
                          ),
                          child: const Center(
                            child: Text(
                              'AGOTADO',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            
            // Información del producto
            Container(
              constraints: const BoxConstraints(
                minHeight: 80,
              ),
              child: Padding(
                padding: EdgeInsets.all(AppSizes.paddingS),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Nombre del producto
                    Text(
                      product.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    SizedBox(height: AppSizes.spaceXS),
                    
                    // Rating
                    Row(
                      children: [
                        Icon(
                          PhosphorIcons.star(PhosphorIconsStyle.fill),
                          size: 12,
                          color: Colors.amber,
                        ),
                        SizedBox(width: AppSizes.spaceXS),
                        Text(
                          '${product.rating}',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          ' (${product.reviewCount})',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: AppSizes.spaceXS),
                    
                    // Precio
                    Row(
                      children: [
                        if (product.hasDiscount) ...[
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          SizedBox(width: AppSizes.spaceXS),
                        ],
                        Text(
                          '\$${product.finalPrice.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: product.hasDiscount 
                              ? AppColors.errorColor
                              : AppColors.primaryColor,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon() {
    switch (product.category.iconName) {
      case 'dress':
        return PhosphorIcons.dress(PhosphorIconsStyle.light);
      case 'tshirt':
        return PhosphorIcons.tShirt(PhosphorIconsStyle.light);
      case 'pants':
        return PhosphorIcons.pants(PhosphorIconsStyle.light);
      case 'handbag':
        return PhosphorIcons.handbag(PhosphorIconsStyle.light);
      default:
        return PhosphorIcons.dress(PhosphorIconsStyle.light);
    }
  }
}