import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/models/category.dart';
import 'package:boutique_app/core/models/product.dart';

class FilterBottomSheet extends StatefulWidget {
  final List<Category> categories;
  final List<Product> allProducts;
  final int? selectedCategoryId;
  final String selectedSize;
  final String selectedColor;
  final double minPrice;
  final double maxPrice;
  final Function(int?, String, String, double, double) onFiltersChanged;

  const FilterBottomSheet({
    super.key,
    required this.categories,
    required this.allProducts,
    required this.selectedCategoryId,
    required this.selectedSize,
    required this.selectedColor,
    required this.minPrice,
    required this.maxPrice,
    required this.onFiltersChanged,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late int? _selectedCategoryId;
  late String _selectedSize;
  late String _selectedColor;
  late double _minPrice;
  late double _maxPrice;
  
  List<String> _availableSizes = [];
  List<String> _availableColors = [];

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.selectedCategoryId;
    _selectedSize = widget.selectedSize;
    _selectedColor = widget.selectedColor;
    _minPrice = widget.minPrice;
    _maxPrice = widget.maxPrice;
    
    _extractSizesAndColors();
  }

  void _extractSizesAndColors() {
    final Set<String> sizesSet = {};
    final Set<String> colorsSet = {};
    
    for (final product in widget.allProducts) {
      sizesSet.addAll(product.sizes);
      colorsSet.addAll(product.colors);
    }
    
    _availableSizes = sizesSet.toList()..sort();
    _availableColors = colorsSet.toList()..sort();
  }

  void _applyFilters() {
    widget.onFiltersChanged(
      _selectedCategoryId,
      _selectedSize,
      _selectedColor,
      _minPrice,
      _maxPrice,
    );
    Navigator.of(context).pop();
  }

  void _clearAllFilters() {
    setState(() {
      _selectedCategoryId = null;
      _selectedSize = '';
      _selectedColor = '';
      _minPrice = 0;
      _maxPrice = 200;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(AppSizes.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryFilter(),
                  SizedBox(height: AppSizes.spaceL),
                  _buildSizeFilter(),
                  SizedBox(height: AppSizes.spaceL),
                  _buildColorFilter(),
                  SizedBox(height: AppSizes.spaceL),
                  _buildPriceFilter(),
                  SizedBox(height: AppSizes.spaceXL),
                ],
              ),
            ),
          ),
          _buildBottomButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingL),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            'Filtros',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: _clearAllFilters,
            child: Text(
              'Limpiar todo',
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(
              PhosphorIcons.x(PhosphorIconsStyle.bold),
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Categoría',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSizes.spaceM),
        Wrap(
          spacing: AppSizes.spaceS,
          runSpacing: AppSizes.spaceS,
          children: widget.categories.map((category) {
            final isSelected = _selectedCategoryId == category.id;
            return FilterChip(
              label: Text(category.name),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategoryId = selected ? category.id : null;
                });
              },
              backgroundColor: AppColors.surfaceColor,
              selectedColor: AppColors.primaryColor.withValues(alpha: 0.2),
              checkmarkColor: AppColors.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primaryColor : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSizeFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Talla',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSizes.spaceM),
        Wrap(
          spacing: AppSizes.spaceS,
          runSpacing: AppSizes.spaceS,
          children: _availableSizes.map((size) {
            final isSelected = _selectedSize == size;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedSize = isSelected ? '' : size;
                });
              },
              child: Container(
                width: 50,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryColor : AppColors.surfaceColor,
                  borderRadius: BorderRadius.circular(AppSizes.radiusS),
                  border: Border.all(
                    color: isSelected ? AppColors.primaryColor : AppColors.borderColor,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    size,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildColorFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSizes.spaceM),
        Column(
          children: _availableColors.map((color) {
            final isSelected = _selectedColor == color;
            return Container(
              margin: EdgeInsets.only(bottom: AppSizes.spaceS),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedColor = isSelected ? '' : color;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingM,
                    vertical: AppSizes.paddingS,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryColor.withValues(alpha: 0.1) : AppColors.surfaceColor,
                    borderRadius: BorderRadius.circular(AppSizes.radiusS),
                    border: Border.all(
                      color: isSelected ? AppColors.primaryColor : AppColors.borderColor,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: _getColorFromName(color),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.borderColor,
                            width: 1,
                          ),
                        ),
                      ),
                      SizedBox(width: AppSizes.spaceM),
                      Expanded(
                        child: Text(
                          color,
                          style: TextStyle(
                            color: isSelected ? AppColors.primaryColor : AppColors.textPrimary,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Icon(
                          PhosphorIcons.check(PhosphorIconsStyle.bold),
                          color: AppColors.primaryColor,
                          size: 16,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPriceFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rango de Precio',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSizes.spaceM),
        
        // Rango de precios
        Row(
          children: [
            Text(
              '\$${_minPrice.toStringAsFixed(0)}',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
            const Spacer(),
            Text(
              '\$${_maxPrice.toStringAsFixed(0)}',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        
        // Slider de rango
        RangeSlider(
          values: RangeValues(_minPrice, _maxPrice),
          min: 0,
          max: 200,
          divisions: 20,
          activeColor: AppColors.primaryColor,
          inactiveColor: AppColors.primaryColor.withValues(alpha: 0.3),
          labels: RangeLabels(
            '\$${_minPrice.toStringAsFixed(0)}',
            '\$${_maxPrice.toStringAsFixed(0)}',
          ),
          onChanged: (values) {
            setState(() {
              _minPrice = values.start;
              _maxPrice = values.end;
            });
          },
        ),
        
        // Presets de precio
        Row(
          children: [
            _buildPricePreset('Hasta \$50', 0, 50),
            SizedBox(width: AppSizes.spaceS),
            _buildPricePreset('\$50 - \$100', 50, 100),
            SizedBox(width: AppSizes.spaceS),
            _buildPricePreset('Más de \$100', 100, 200),
          ],
        ),
      ],
    );
  }

  Widget _buildPricePreset(String label, double min, double max) {
    final isSelected = _minPrice == min && _maxPrice == max;
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _minPrice = min;
            _maxPrice = max;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.paddingS,
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(AppSizes.radiusS),
            border: Border.all(
              color: isSelected ? AppColors.primaryColor : AppColors.borderColor,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: EdgeInsets.all(AppSizes.paddingL),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: AppColors.borderColor,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: AppSizes.paddingM),
                  side: const BorderSide(color: AppColors.primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  ),
                ),
                child: Text(
                  'Cancelar',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(width: AppSizes.spaceM),
            Expanded(
              child: ElevatedButton(
                onPressed: _applyFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(vertical: AppSizes.paddingM),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  ),
                ),
                child: const Text(
                  'Aplicar',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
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