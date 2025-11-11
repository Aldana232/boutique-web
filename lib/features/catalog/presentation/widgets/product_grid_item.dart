import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/models/product.dart';

class ProductGridItem extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;
  final bool isListView;

  const ProductGridItem({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteToggle,
    this.isListView = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isListView) {
      return _buildListItem(context);
    } else {
      return _buildGridItem(context);
    }
  }

  Widget _buildGridItem(BuildContext context) {
    return Card(
      elevation: 2,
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
                        size: 50,
                        color: AppColors.primaryColor.withValues(alpha: 0.6),
                      ),
                    ),
                    
                    // Badge de descuento
                    if (product.hasDiscount)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingS,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorColor,
                            borderRadius: BorderRadius.circular(AppSizes.radiusS),
                          ),
                          child: Text(
                            '-${product.discountPercentage.toStringAsFixed(0)}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    
                    // Botón de favorito
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          onFavoriteToggle();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(
                            isFavorite
                                ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
                                : PhosphorIcons.heart(PhosphorIconsStyle.regular),
                            size: 16,
                            color: isFavorite ? AppColors.errorColor : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    
                    // Badge de sin stock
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
                                fontSize: 12,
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
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(AppSizes.paddingS),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre del producto
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const Spacer(),
                    
                    // Colores disponibles
                    if (product.colors.isNotEmpty) ...[
                      Row(
                        children: [
                          ...product.colors.take(3).map((color) {
                            return Container(
                              width: 12,
                              height: 12,
                              margin: const EdgeInsets.only(right: 4),
                              decoration: BoxDecoration(
                                color: _getColorFromName(color),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.borderColor,
                                  width: 0.5,
                                ),
                              ),
                            );
                          }),
                          if (product.colors.length > 3)
                            Text(
                              '+${product.colors.length - 3}',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                    ],
                    
                    // Precio y rating
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (product.hasDiscount) ...[
                                Text(
                                  '\$${product.price.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 10,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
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
                        ),
                        Row(
                          children: [
                            Icon(
                              PhosphorIcons.star(PhosphorIconsStyle.fill),
                              size: 12,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              product.rating.toString(),
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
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

  Widget _buildListItem(BuildContext context) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.only(bottom: AppSizes.spaceM),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Padding(
          padding: EdgeInsets.all(AppSizes.paddingM),
          child: Row(
            children: [
              // Imagen del producto
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.surfaceColor,
                  borderRadius: BorderRadius.circular(AppSizes.radiusS),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        _getCategoryIcon(),
                        size: 40,
                        color: AppColors.primaryColor.withValues(alpha: 0.6),
                      ),
                    ),
                    if (product.hasDiscount)
                      Positioned(
                        top: 4,
                        left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.errorColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '-${product.discountPercentage.toStringAsFixed(0)}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              
              SizedBox(width: AppSizes.spaceM),
              
              // Información del producto
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    SizedBox(height: AppSizes.spaceXS),
                    
                    // Categoría
                    Text(
                      product.category.name,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    
                    SizedBox(height: AppSizes.spaceS),
                    
                    // Precio y rating
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (product.hasDiscount) ...[
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                            Text(
                              '\$${product.finalPrice.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: product.hasDiscount 
                                    ? AppColors.errorColor
                                    : AppColors.primaryColor,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Icon(
                              PhosphorIcons.star(PhosphorIconsStyle.fill),
                              size: 14,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${product.rating} (${product.reviewCount})',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Botón de favorito
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  onFavoriteToggle();
                },
                child: Container(
                  padding: EdgeInsets.all(AppSizes.paddingS),
                  decoration: BoxDecoration(
                    color: isFavorite 
                        ? AppColors.primaryColor.withValues(alpha: 0.1)
                        : AppColors.surfaceColor,
                    borderRadius: BorderRadius.circular(AppSizes.radiusS),
                  ),
                  child: Icon(
                    isFavorite
                        ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
                        : PhosphorIcons.heart(PhosphorIconsStyle.regular),
                    size: 20,
                    color: isFavorite ? AppColors.errorColor : AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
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

  Color _getColorFromName(String colorName) {
    final lowercaseName = colorName.toLowerCase();
    
    if (lowercaseName.contains('rosa') || lowercaseName.contains('pink')) {
      return const Color(0xFFF8BBD9);
    } else if (lowercaseName.contains('beige') || lowercaseName.contains('dorado')) {
      return const Color(0xFFE8D5B7);
    } else if (lowercaseName.contains('blanco') || lowercaseName.contains('white')) {
      return const Color(0xFFFFFFFF);
    } else if (lowercaseName.contains('negro') || lowercaseName.contains('black')) {
      return const Color(0xFF2E2E2E);
    } else if (lowercaseName.contains('gris') || lowercaseName.contains('gray')) {
      return const Color(0xFF808080);
    } else if (lowercaseName.contains('azul') || lowercaseName.contains('blue')) {
      return const Color(0xFF2196F3);
    } else if (lowercaseName.contains('verde') || lowercaseName.contains('green')) {
      return const Color(0xFF4CAF50);
    } else if (lowercaseName.contains('rojo') || lowercaseName.contains('red')) {
      return const Color(0xFFF44336);
    } else {
      return AppColors.primaryColor;
    }
  }
}