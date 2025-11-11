import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/constants/app_strings.dart';
import 'package:boutique_app/core/constants/app_sizes.dart';
import 'package:boutique_app/core/routes/app_routes.dart';
import 'package:boutique_app/core/models/category.dart';
import 'package:boutique_app/core/models/product.dart';
import 'package:boutique_app/core/services/mock_data_service.dart';
import 'package:boutique_app/core/services/cart_service.dart';
import 'package:boutique_app/core/services/auth_service.dart';
import 'package:boutique_app/features/home/presentation/widgets/search_bar.dart' as custom;
import 'package:boutique_app/features/home/presentation/widgets/promo_banner.dart';
import 'package:boutique_app/features/home/presentation/widgets/category_chip.dart';
import 'package:boutique_app/features/home/presentation/widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final CartService _cartService = CartService();
  final AuthService _authService = AuthService();
  
  // Datos desde el servicio simulado
  late List<Category> _categories;
  late List<Product> _featuredProducts;
  late List<Product> _displayedProducts;
  Category? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _loadData();
    _cartService.addListener(_onCartChanged);
  }

  void _onCartChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _loadData() {
    _categories = MockDataService.getCategories();
    _featuredProducts = MockDataService.getFeaturedProducts();
    _displayedProducts = _featuredProducts;
    _selectedCategory = _categories.first; // "Todos"
  }

  void _onCategorySelected(Category category) {
    setState(() {
      _selectedCategory = category;
      if (category.id == 0) {
        _displayedProducts = MockDataService.getFeaturedProducts();
      } else {
        _displayedProducts = MockDataService.getProductsByCategory(category.id);
      }
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _displayedProducts = _selectedCategory?.id == 0 
          ? MockDataService.getFeaturedProducts()
          : MockDataService.getProductsByCategory(_selectedCategory!.id);
      } else {
        _displayedProducts = MockDataService.searchProducts(query);
      }
    });
  }

  void _onProductTapped(Product product) {
    context.push('${AppRoutes.productDetail}/${product.id}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: Badge(
        isLabelVisible: _cartService.itemCount > 0,
        label: Text('${_cartService.itemCount}'),
        backgroundColor: AppColors.errorColor,
        textColor: Colors.white,
        child: FloatingActionButton(
          onPressed: () {
            HapticFeedback.lightImpact();
            context.push('/cart');
          },
          backgroundColor: AppColors.primaryColor,
          child: Icon(
            PhosphorIcons.shoppingCart(PhosphorIconsStyle.fill),
            color: AppColors.textOnPrimary,
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '¡Hola! 👋',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            _authService.clienteNombre ?? 'Usuario',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            PhosphorIcons.dress(PhosphorIconsStyle.bold),
            color: AppColors.primaryColor,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            context.push(AppRoutes.catalog);
          },
          tooltip: 'Ver Catálogo',
        ),
        IconButton(
          icon: Icon(
            PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.regular),
            color: AppColors.textPrimary,
          ),
          onPressed: () {
            context.push(AppRoutes.catalog);
          },
          tooltip: 'Buscar productos',
        ),
        // Carrito con badge
        Stack(
          children: [
            IconButton(
              icon: Icon(
                PhosphorIcons.shoppingCart(PhosphorIconsStyle.regular),
                color: AppColors.textPrimary,
              ),
              onPressed: () {
                HapticFeedback.lightImpact();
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
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 20,
                    minHeight: 20,
                  ),
                  child: Text(
                    '${_cartService.itemCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        IconButton(
          icon: Icon(
            PhosphorIcons.bell(PhosphorIconsStyle.regular),
            color: AppColors.textPrimary,
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Notificaciones próximamente disponibles'),
                backgroundColor: AppColors.infoColor,
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSizes.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(),
          SizedBox(height: AppSizes.spaceL),
          _buildPromoBanner(),
          SizedBox(height: AppSizes.spaceL),
          _buildQuickAccess(),
          SizedBox(height: AppSizes.spaceL),
          _buildCategoriesSection(),
          SizedBox(height: AppSizes.spaceL),
          _buildProductsSection(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return custom.SearchBar(
      controller: _searchController,
      onChanged: _onSearchChanged,
      onTap: () {
        // TODO: Navegar a pantalla de búsqueda completa
      },
    );
  }

  Widget _buildPromoBanner() {
    return PromoBanner(
      onButtonPressed: () {
        context.push(AppRoutes.catalog);
      },
    );
  }

  Widget _buildQuickAccess() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Acceso Rápido',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSizes.spaceM),
        Row(
          children: [
            Expanded(
              child: _buildQuickAccessCard(
                icon: PhosphorIcons.dress(PhosphorIconsStyle.fill),
                title: 'Catálogo Completo',
                subtitle: 'Ver todos los productos',
                color: AppColors.primaryColor,
                onTap: () => context.push(AppRoutes.catalog),
              ),
            ),
            SizedBox(width: AppSizes.spaceM),
            Expanded(
              child: _buildQuickAccessCard(
                icon: PhosphorIcons.percent(PhosphorIconsStyle.fill),
                title: 'Ofertas',
                subtitle: 'Productos con descuento',
                color: AppColors.errorColor,
                onTap: () => context.push('${AppRoutes.catalog}?discount=true'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAccessCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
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
        child: Container(
          padding: EdgeInsets.all(AppSizes.paddingM),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.radiusM),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.1),
                color.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(AppSizes.paddingM),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),
              SizedBox(height: AppSizes.spaceS),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSizes.spaceXS),
              Text(
                subtitle,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppStrings.categories,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Ver todas las categorías'),
                    backgroundColor: AppColors.infoColor,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                AppStrings.seeAll,
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.spaceM),
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory?.id == category.id;
              
              return CategoryChip(
                category: category,
                isSelected: isSelected,
                onTap: _onCategorySelected,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectedCategory?.id == 0 
                ? AppStrings.featuredProducts 
                : 'Productos de ${_selectedCategory?.name}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            if (_displayedProducts.length > 4)
              TextButton(
                onPressed: () {
                  context.push('${AppRoutes.catalog}?categoryId=${_selectedCategory?.id ?? 0}');
                },
                child: Text(
                  AppStrings.seeAll,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: AppSizes.spaceM),
        if (_displayedProducts.isEmpty)
          Center(
            child: Column(
              children: [
                SizedBox(height: AppSizes.spaceXL),
                Icon(
                  PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.light),
                  size: 64,
                  color: AppColors.textSecondary.withValues(alpha: 0.5),
                ),
                SizedBox(height: AppSizes.spaceM),
                Text(
                  'No se encontraron productos',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: AppSizes.spaceM,
              mainAxisSpacing: AppSizes.spaceM,
            ),
            itemCount: _displayedProducts.length,
            itemBuilder: (context, index) {
              final product = _displayedProducts[index];
              return ProductCard(
                product: product,
                onTap: () => _onProductTapped(product),
              );
            },
          ),
      ],
    );
  }



  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
        
        // Navegación real
        switch (index) {
          case 0:
            // Ya estamos en Home
            break;
          case 1:
            // Navegar al Catálogo
            context.push(AppRoutes.catalog);
            break;
          case 2:
            // Navegar al Carrito
            HapticFeedback.lightImpact();
            context.push('/cart');
            break;
          case 3:
            // Navegar a Mis Pedidos
            HapticFeedback.lightImpact();
            context.push('/orders');
            break;
          case 4:
            // Navegar a Perfil
            HapticFeedback.lightImpact();
            context.push('/profile');
            break;
        }
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.surfaceColor,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.textSecondary,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: [
        BottomNavigationBarItem(
          icon: Icon(PhosphorIcons.house(PhosphorIconsStyle.regular)),
          activeIcon: Icon(PhosphorIcons.house(PhosphorIconsStyle.fill)),
          label: AppStrings.home,
        ),
        BottomNavigationBarItem(
          icon: Icon(PhosphorIcons.dress(PhosphorIconsStyle.regular)),
          activeIcon: Icon(PhosphorIcons.dress(PhosphorIconsStyle.fill)),
          label: AppStrings.catalog,
        ),
        BottomNavigationBarItem(
          icon: Icon(PhosphorIcons.shoppingCart(PhosphorIconsStyle.regular)),
          activeIcon: Icon(PhosphorIcons.shoppingCart(PhosphorIconsStyle.fill)),
          label: 'Carrito',
        ),
        BottomNavigationBarItem(
          icon: Icon(PhosphorIcons.package(PhosphorIconsStyle.regular)),
          activeIcon: Icon(PhosphorIcons.package(PhosphorIconsStyle.fill)),
          label: AppStrings.orders,
        ),
        BottomNavigationBarItem(
          icon: Icon(PhosphorIcons.user(PhosphorIconsStyle.regular)),
          activeIcon: Icon(PhosphorIcons.user(PhosphorIconsStyle.fill)),
          label: AppStrings.profile,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _cartService.removeListener(_onCartChanged);
    super.dispose();
  }
}