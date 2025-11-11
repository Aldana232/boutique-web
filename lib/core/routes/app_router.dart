import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:boutique_app/core/routes/app_routes.dart';
import 'package:boutique_app/features/splash/presentation/pages/splash_page.dart';
import 'package:boutique_app/features/auth/presentation/pages/login_page.dart';
import 'package:boutique_app/features/auth/presentation/pages/register_page.dart';
import 'package:boutique_app/features/home/presentation/pages/home_page.dart';
import 'package:boutique_app/features/catalog/presentation/pages/catalog_page.dart';
import 'package:boutique_app/features/product/presentation/pages/product_detail_page.dart';
import 'package:boutique_app/features/cart/presentation/pages/cart_page.dart';
import 'package:boutique_app/features/payment/presentation/pages/payment_page.dart';
import 'package:boutique_app/features/payment/presentation/pages/payment_confirmation_page.dart';
import 'package:boutique_app/features/orders/presentation/pages/orders_page.dart';
import 'package:boutique_app/features/orders/presentation/pages/order_detail_page.dart';
import 'package:boutique_app/features/profile/presentation/pages/profile_page.dart';
import 'package:boutique_app/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:boutique_app/features/profile/presentation/pages/settings_page.dart';
import 'package:boutique_app/core/models/venta.dart';
import 'package:boutique_app/core/models/payment.dart';

class AppRouter {
  static GoRouter get router {
    return GoRouter(
      initialLocation: AppRoutes.splash,
      routes: [
        // Splash Screen
        GoRoute(
          path: AppRoutes.splash,
          name: 'splash',
          builder: (context, state) => const SplashPage(),
        ),
        
        // Authentication Routes
        GoRoute(
          path: AppRoutes.login,
          name: 'login',
          builder: (context, state) => const LoginPage(),
        ),
        
        GoRoute(
          path: AppRoutes.register,
          name: 'register',
          builder: (context, state) => const RegisterPage(),
        ),
        
        // Home Route
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        
        // Catalog Route
        GoRoute(
          path: AppRoutes.catalog,
          name: 'catalog',
          builder: (context, state) {
            final categoryId = state.uri.queryParameters['categoryId'];
            return CatalogPage(
              categoryId: categoryId != null ? int.tryParse(categoryId) : null,
            );
          },
        ),
        
        // Product Detail Route
        GoRoute(
          path: '${AppRoutes.productDetail}/:productId',
          name: 'productDetail',
          builder: (context, state) {
            final productId = int.parse(state.pathParameters['productId']!);
            return ProductDetailPage(productId: productId);
          },
        ),

        // Cart Route
        GoRoute(
          path: '/cart',
          name: 'cart',
          builder: (context, state) => const CartPage(),
        ),

        // Payment Routes
        GoRoute(
          path: '/payment',
          name: 'payment',
          builder: (context, state) => const PaymentPage(),
        ),

        GoRoute(
          path: '/payment-confirmation',
          name: 'paymentConfirmation',
          builder: (context, state) {
            final paymentResult = state.extra as Map<String, dynamic>? ?? {};
            return PaymentConfirmationPage(paymentResult: paymentResult);
          },
        ),

        // Orders Routes
        GoRoute(
          path: '/orders',
          name: 'orders',
          builder: (context, state) => const OrdersPage(),
        ),

        GoRoute(
          path: '/order-detail',
          name: 'orderDetail',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>? ?? {};
            final venta = extra['venta'] as Venta?;
            final payment = extra['payment'] as Payment?;
            
            if (venta == null) {
              return const Scaffold(
                body: Center(
                  child: Text('Error: Pedido no encontrado'),
                ),
              );
            }
            
            return OrderDetailPage(
              venta: venta,
              payment: payment,
            );
          },
        ),

        // Profile Routes
        GoRoute(
          path: '/profile',
          name: 'profile',
          builder: (context, state) => const ProfilePage(),
        ),

        GoRoute(
          path: '/edit-profile',
          name: 'editProfile',
          builder: (context, state) => const EditProfilePage(),
        ),

        GoRoute(
          path: '/settings',
          name: 'settings',
          builder: (context, state) => const SettingsPage(),
        ),
      ],
      
      // Manejo de errores de navegación
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                'Página no encontrada',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Ruta: ${state.uri}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go(AppRoutes.splash),
                child: const Text('Ir al inicio'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}