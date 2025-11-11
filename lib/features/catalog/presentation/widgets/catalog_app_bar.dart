import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/services/cart_service.dart';

class CatalogAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onViewToggle;
  final bool isGridView;

  const CatalogAppBar({
    super.key,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onViewToggle,
    required this.isGridView,
  });

  @override
  State<CatalogAppBar> createState() => _CatalogAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CatalogAppBarState extends State<CatalogAppBar> {
  final CartService _cartService = CartService();

  @override
  void initState() {
    super.initState();
    _cartService.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    _cartService.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 2,
      shadowColor: AppColors.shadowColor,
      leading: IconButton(
        onPressed: () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          } else {
            // Si no puede hacer pop, navegar al home
            Navigator.of(context).pushReplacementNamed('/home');
          }
        },
        icon: Icon(
          PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold),
          color: AppColors.textPrimary,
        ),
      ),
      title: SizedBox(
        height: 40,
        child: TextField(
          onChanged: widget.onSearchChanged,
          decoration: InputDecoration(
            hintText: 'Buscar productos...',
            hintStyle: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            prefixIcon: Icon(
              PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.regular),
              color: AppColors.textSecondary,
              size: 20,
            ),
            filled: true,
            fillColor: AppColors.surfaceColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.paddingM,
              vertical: AppSizes.paddingS,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 2,
              ),
            ),
          ),
        ),
      ),
      actions: [
        // Carrito con badge
        Stack(
          children: [
            IconButton(
              icon: Icon(
                PhosphorIcons.shoppingCart(PhosphorIconsStyle.regular),
                color: AppColors.textPrimary,
              ),
              onPressed: () {
                context.push('/cart');
              },
              tooltip: 'Carrito de compras',
            ),
            if (_cartService.itemCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.errorColor,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    '${_cartService.itemCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        IconButton(
          onPressed: widget.onViewToggle,
          icon: Icon(
            widget.isGridView 
                ? PhosphorIcons.list(PhosphorIconsStyle.bold)
                : PhosphorIcons.gridNine(PhosphorIconsStyle.bold),
            color: AppColors.textPrimary,
          ),
          tooltip: widget.isGridView ? 'Vista de lista' : 'Vista de grilla',
        ),
        SizedBox(width: AppSizes.paddingS),
      ],
    );
  }
}