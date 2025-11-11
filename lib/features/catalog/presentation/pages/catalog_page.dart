import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/routes/app_routes.dart';
import 'package:boutique_app/core/models/category.dart';
import 'package:boutique_app/core/models/product.dart';
import 'package:boutique_app/core/services/mock_data_service.dart';

import 'package:boutique_app/features/catalog/presentation/widgets/filter_bottom_sheet.dart';
import 'package:boutique_app/features/catalog/presentation/widgets/product_grid_item.dart';
import 'package:boutique_app/features/catalog/presentation/widgets/catalog_app_bar.dart';

class CatalogPage extends StatefulWidget {
  final int? categoryId;

  const CatalogPage({
    super.key,
    this.categoryId,
  });

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  List<Category> _categories = [];
  final Set<int> _favoriteProducts = {};
  
  // Filtros
  int? _selectedCategoryId;
  String _selectedSize = '';
  String _selectedColor = '';
  double _minPrice = 0;
  double _maxPrice = 200;
  String _sortBy = 'name'; // name, price_low, price_high, rating, newest
  String _searchQuery = '';
  
  bool _isLoading = true;
  bool _isGridView = true; // true = grid, false = list

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.categoryId;
    _loadData();
  }

  void _loadData() {
    setState(() {
      _isLoading = true;
    });

    // Simular carga de datos
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        _categories = MockDataService.getCategories();
        _allProducts = MockDataService.getProducts();
        _filteredProducts = List.from(_allProducts);
        _isLoading = false;
      });
      
      _applyFilters();
    });
  }

  void _applyFilters() {
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        // Filtro por categoría
        if (_selectedCategoryId != null && _selectedCategoryId != 0) {
          if (product.category.id != _selectedCategoryId) return false;
        }
        
        // Filtro por talla
        if (_selectedSize.isNotEmpty) {
          if (!product.sizes.contains(_selectedSize)) return false;
        }
        
        // Filtro por color
        if (_selectedColor.isNotEmpty) {
          if (!product.colors.any((color) => 
              color.toLowerCase().contains(_selectedColor.toLowerCase()))) {
            return false;
          }
        }
        
        // Filtro por precio
        if (product.finalPrice < _minPrice || product.finalPrice > _maxPrice) {
          return false;
        }
        
        // Filtro por búsqueda
        if (_searchQuery.isNotEmpty) {
          final query = _searchQuery.toLowerCase();
          if (!product.name.toLowerCase().contains(query) &&
              !product.description.toLowerCase().contains(query) &&
              !product.category.name.toLowerCase().contains(query)) {
            return false;
          }
        }
        
        return true;
      }).toList();
      
      _sortProducts();
    });
  }

  void _sortProducts() {
    switch (_sortBy) {
      case 'name':
        _filteredProducts.sort((a, b) => a.name.compareTo(b.name));
        break;
      case 'price_low':
        _filteredProducts.sort((a, b) => a.finalPrice.compareTo(b.finalPrice));
        break;
      case 'price_high':
        _filteredProducts.sort((a, b) => b.finalPrice.compareTo(a.finalPrice));
        break;
      case 'rating':
        _filteredProducts.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'newest':
        _filteredProducts.sort((a, b) => b.id.compareTo(a.id));
        break;
    }
  }

  void _toggleFavorite(int productId) {
    HapticFeedback.lightImpact();
    setState(() {
      if (_favoriteProducts.contains(productId)) {
        _favoriteProducts.remove(productId);
      } else {
        _favoriteProducts.add(productId);
      }
    });
    
    // TODO: Guardar en localStorage o sincronizar con servidor
    final isFavorite = _favoriteProducts.contains(productId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Agregado a favoritos' : 'Removido de favoritos',
        ),
        backgroundColor: isFavorite ? AppColors.successColor : AppColors.infoColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        categories: _categories,
        allProducts: _allProducts,
        selectedCategoryId: _selectedCategoryId,
        selectedSize: _selectedSize,
        selectedColor: _selectedColor,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        onFiltersChanged: (categoryId, size, color, minPrice, maxPrice) {
          setState(() {
            _selectedCategoryId = categoryId;
            _selectedSize = size;
            _selectedColor = color;
            _minPrice = minPrice;
            _maxPrice = maxPrice;
          });
          _applyFilters();
        },
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      _selectedCategoryId = null;
      _selectedSize = '';
      _selectedColor = '';
      _minPrice = 0;
      _maxPrice = 200;
      _searchQuery = '';
    });
    _applyFilters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CatalogAppBar(
        searchQuery: _searchQuery,
        onSearchChanged: (query) {
          setState(() {
            _searchQuery = query;
          });
          _applyFilters();
        },
        onViewToggle: () {
          setState(() {
            _isGridView = !_isGridView;
          });
        },
        isGridView: _isGridView,
      ),
      body: _isLoading ? _buildLoadingState() : _buildContent(),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppColors.primaryColor,
          ),
          SizedBox(height: 16),
          Text(
            'Cargando productos...',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        _buildFilterBar(),
        Expanded(
          child: _filteredProducts.isEmpty
              ? _buildEmptyState()
              : _buildProductGrid(),
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    final hasActiveFilters = _selectedCategoryId != null ||
        _selectedSize.isNotEmpty ||
        _selectedColor.isNotEmpty ||
        _minPrice > 0 ||
        _maxPrice < 200;

    return Container(
      padding: EdgeInsets.all(AppSizes.paddingM),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Botón de filtros
          ElevatedButton.icon(
            onPressed: _showFilters,
            icon: Icon(
              PhosphorIcons.funnel(PhosphorIconsStyle.regular),
              size: 18,
            ),
            label: Text(
              hasActiveFilters ? 'Filtros (activos)' : 'Filtros',
              style: const TextStyle(fontSize: 14),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: hasActiveFilters 
                  ? AppColors.primaryColor 
                  : AppColors.surfaceColor,
              foregroundColor: hasActiveFilters 
                  ? Colors.white 
                  : AppColors.textPrimary,
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingM,
                vertical: AppSizes.paddingS,
              ),
            ),
          ),
          
          SizedBox(width: AppSizes.spaceM),
          
          // Dropdown de ordenamiento
          Expanded(
            child: DropdownButtonFormField<String>(
              initialValue: _sortBy,
              decoration: InputDecoration(
                labelText: 'Ordenar por',
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingM,
                  vertical: AppSizes.paddingS,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusS),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'name', child: Text('Nombre')),
                DropdownMenuItem(value: 'price_low', child: Text('Precio: Menor a Mayor')),
                DropdownMenuItem(value: 'price_high', child: Text('Precio: Mayor a Menor')),
                DropdownMenuItem(value: 'rating', child: Text('Mejor Calificados')),
                DropdownMenuItem(value: 'newest', child: Text('Más Recientes')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _sortBy = value;
                  });
                  _sortProducts();
                }
              },
            ),
          ),
          
          if (hasActiveFilters) ...[
            SizedBox(width: AppSizes.spaceS),
            IconButton(
              onPressed: _clearFilters,
              icon: Icon(
                PhosphorIcons.x(PhosphorIconsStyle.bold),
                color: AppColors.errorColor,
              ),
              tooltip: 'Limpiar filtros',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.light),
            size: 80,
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          SizedBox(height: AppSizes.spaceL),
          Text(
            'No se encontraron productos',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppSizes.spaceM),
          Text(
            'Intenta ajustar los filtros o buscar algo diferente',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          SizedBox(height: AppSizes.spaceL),
          ElevatedButton(
            onPressed: _clearFilters,
            child: const Text('Limpiar filtros'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    return RefreshIndicator(
      onRefresh: () async {
        _loadData();
      },
      color: AppColors.primaryColor,
      child: Padding(
        padding: EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contador de productos
            Padding(
              padding: EdgeInsets.only(bottom: AppSizes.spaceM),
              child: Text(
                '${_filteredProducts.length} producto${_filteredProducts.length != 1 ? 's' : ''} encontrado${_filteredProducts.length != 1 ? 's' : ''}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            
            // Grid de productos
            Expanded(
              child: _isGridView 
                  ? _buildGridView()
                  : _buildListView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        return ProductGridItem(
          product: product,
          isFavorite: _favoriteProducts.contains(product.id),
          onTap: () => context.push('${AppRoutes.productDetail}/${product.id}'),
          onFavoriteToggle: () => _toggleFavorite(product.id),
        );
      },
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        return ProductGridItem(
          product: product,
          isFavorite: _favoriteProducts.contains(product.id),
          isListView: true,
          onTap: () => context.push('${AppRoutes.productDetail}/${product.id}'),
          onFavoriteToggle: () => _toggleFavorite(product.id),
        );
      },
    );
  }
}