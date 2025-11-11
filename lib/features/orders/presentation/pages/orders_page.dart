import 'package:flutter/material.dart';
import '../../../../core/utils/debug.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:boutique_app/core/constants/app_colors.dart';
import 'package:boutique_app/core/services/payment_service.dart';
import 'package:boutique_app/core/services/auth_service.dart';
import 'package:boutique_app/core/models/venta.dart';
import 'package:boutique_app/core/models/payment.dart';
import 'package:boutique_app/core/models/cart_item.dart';


class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  final PaymentService _paymentService = PaymentService();
  final AuthService _authService = AuthService();
  bool _isLoading = true;
  List<Venta> _orders = [];

  @override
  void initState() {
    super.initState();
    
    // Escuchar cambios en PaymentService
    _paymentService.addListener(_onPaymentServiceChanged);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrders();
    });
  }

  @override
  void dispose() {
    _paymentService.removeListener(_onPaymentServiceChanged);
    super.dispose();
  }

  void _onPaymentServiceChanged() {
    // Recargar pedidos cuando haya cambios en el servicio
    if (mounted) {
      Debug.log('🔄 PaymentService changed, reloading orders...');
      _loadOrders();
    }
  }

  Future<void> _loadOrders() async {
    Debug.log('🚀 === LOADING ORDERS DEBUG ===');
    
    setState(() {
      _isLoading = true;
    });

    try {
      // Paso 1: Asegurar cliente autenticado
      Debug.log('Step 1: Ensuring authenticated client...');
      _authService.ensureClienteActive();
      final clienteInfo = _authService.getClienteInfo();
      final clienteId = clienteInfo['id'] as String;
      Debug.log('  Client: ${clienteInfo['nombre']} (ID: $clienteId)');
      
      // Paso 2: Verificar el servicio
      Debug.log('Step 2: Checking PaymentService instance...');
      Debug.log('  Service instance: $_paymentService');
      Debug.log('  Has data initially: ${_paymentService.hasData}');
      Debug.log('  Total ventas: ${_paymentService.totalVentas}');
      
      // Paso 3: Forzar datos de ejemplo
      Debug.log('Step 3: Ensuring sample data...');
      _paymentService.ensureSampleData();
      _paymentService.debugShowAllData();
      Debug.log('  After ensure - Has data: ${_paymentService.hasData}');
      Debug.log('  After ensure - Total ventas: ${_paymentService.totalVentas}');
      
      // Paso 4: Cargar datos
      Debug.log('Step 4: Loading from database...');
      await _paymentService.loadDataFromDatabase();
      
      // Paso 5: Obtener pedidos para cliente específico
      Debug.log('Step 5: Getting orders for client: $clienteId');
      final orders = _paymentService.getUserOrders(clienteId);
      Debug.log('  Orders found: ${orders.length}');
      
      // Paso 5: Debug de todos los datos
      Debug.log('Step 5: All available data debug:');
      final allVentas = _paymentService.ventas;
      Debug.log('  Total ventas in service: ${allVentas.length}');
      for (var i = 0; i < allVentas.length; i++) {
        final venta = allVentas[i];
        Debug.log('    [$i] ID:${venta.id} Client:${venta.clienteId} Number:${venta.numeroVenta}');
      }
      
      setState(() {
        _orders = orders;
        _isLoading = false;
      });
      
      Debug.log('✅ Final result: ${_orders.length} orders displayed');
      Debug.log('🚀 === END LOADING DEBUG ===\n');
      
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      Debug.log('❌ ERROR in _loadOrders: $e');
      
      // Mostrar error al usuario
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al cargar pedidos: ${e.toString()}'),
            backgroundColor: AppColors.errorColor,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/home');
            }
          },
          icon: Icon(
            PhosphorIcons.arrowLeft(PhosphorIconsStyle.bold),
            color: AppColors.textPrimary,
          ),
        ),
        title: const Text(
          'Mis Pedidos',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          // Botón temporal de debug
          IconButton(
            onPressed: () {
              Debug.log('🔄 Manual reload triggered by user');
              _paymentService.debugShowAllData();
              _loadOrders();
            },
            icon: Icon(
              PhosphorIcons.arrowClockwise(PhosphorIconsStyle.bold),
              color: AppColors.primaryColor,
            ),
            tooltip: 'Recargar pedidos',
          ),
        ],
      ),
      body: _isLoading ? _buildLoadingView() : _buildOrdersList(),
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primaryColor,
      ),
    );
  }

  Widget _buildOrdersList() {
    if (_orders.isEmpty) {
      return _buildEmptyView();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _orders.length,
      itemBuilder: (context, index) {
        final order = _orders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                PhosphorIcons.package(PhosphorIconsStyle.regular),
                size: 64,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No tienes pedidos aún',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Cuando hagas tu primer pedido aparecerá aquí',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            // Info de debug
            Text(
              'Debug: ${_orders.length} pedidos encontrados',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // Botón para crear datos de prueba
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Debug.log('🔄 Manually creating sample data...');
                  _paymentService.forceRegenerate();
                  _loadOrders();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Crear Datos de Prueba',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Botón para simular nueva compra
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: _simulateNewPurchase,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.accentColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Simular Nueva Compra',
                  style: TextStyle(
                    color: AppColors.accentColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: () {
                  context.push('/catalog');
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.primaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Explorar Catálogo',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 16,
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

  Widget _buildOrderCard(Venta order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.numeroVenta,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              _buildStatusChip(order.estado),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                PhosphorIcons.calendar(PhosphorIconsStyle.regular),
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                _formatDate(order.fechaVenta),
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                '\$${order.total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${order.productos.length} producto${order.productos.length != 1 ? 's' : ''}',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 36,
            child: OutlinedButton(
              onPressed: () => _viewOrderDetails(order),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.primaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Ver Detalles',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(EstadoVenta estado) {
    Color backgroundColor;
    Color textColor;

    switch (estado) {
      case EstadoVenta.entregado:
        backgroundColor = AppColors.successColor.withValues(alpha: 0.1);
        textColor = AppColors.successColor;
        break;
      case EstadoVenta.enCamino:
        backgroundColor = AppColors.infoColor.withValues(alpha: 0.1);
        textColor = AppColors.infoColor;
        break;
      case EstadoVenta.pendiente:
        backgroundColor = AppColors.warningColor.withValues(alpha: 0.1);
        textColor = AppColors.warningColor;
        break;
      case EstadoVenta.cancelado:
        backgroundColor = AppColors.errorColor.withValues(alpha: 0.1);
        textColor = AppColors.errorColor;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        estado.displayName,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  void _viewOrderDetails(Venta order) {
    Debug.log('🔍 Opening order details for: ${order.numeroVenta}');
    
    try {
      // Obtener detalles del pedido
      final orderDetails = _paymentService.getOrderDetails(order.id!);
      final payment = orderDetails['pago'] as Payment?;
      
      Debug.log('   Payment found: ${payment != null}');
      Debug.log('   Order total: \$${order.total}');
      Debug.log('   Products count: ${order.productos.length}');
      
      // Navegar a página de detalles del pedido usando GoRouter
      context.push(
        '/order-detail',
        extra: {
          'venta': order,
          'payment': payment,
        },
      );
      
    } catch (e) {
      Debug.log('❌ Error loading order details: $e');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar detalles: ${e.toString()}'),
          backgroundColor: AppColors.errorColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
      'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
    ];
    
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  Future<void> _simulateNewPurchase() async {
    Debug.log('🛒 Simulating new purchase...');
    
    try {
      // Obtener cliente autenticado
      _authService.ensureClienteActive();
      final clienteId = _authService.getDefaultClienteId();
      
      // Crear una venta simulada directamente
      final now = DateTime.now();
      final ventaId = now.millisecondsSinceEpoch;
      
      // Productos simulados para la nueva compra
      final productosSimulados = [
        CartItem(
          id: ventaId + 1,
          productId: 999,
          productName: 'Producto de Prueba ${now.hour}:${now.minute}',
          productImage: 'https://via.placeholder.com/300x400/FFB6C1/8B008B?text=Test',
          unitPrice: 59.99,
          selectedSize: 'M',
          selectedColor: 'Rosa',
          quantity: 1,
        ),
      ];
      
      // Crear venta directamente
      final venta = Venta(
        id: ventaId,
        clienteId: clienteId, // Usar el mismo cliente autenticado
        numeroVenta: 'ORD-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${ventaId.toString().substring(ventaId.toString().length - 4)}',
        productos: productosSimulados,
        subtotal: 59.99,
        impuestos: 9.00,
        total: 68.99,
        fechaVenta: now,
        estado: EstadoVenta.pendiente,
        notasAdicionales: 'Compra de prueba simulada',
        direccionEntrega: 'Dirección de prueba 123',
      );
      
      // Crear pago asociado
      final payment = Payment(
        id: ventaId + 1000,
        ventaId: ventaId,
        metodoPago: PaymentMethod.tarjeta,
        monto: 68.99,
        notaAdicional: 'Pago de prueba simulado',
        direccionEntrega: 'Dirección de prueba 123',
        fechaPago: now,
        estado: 'completado',
      );
      
      // Agregar a través del método del servicio
      _paymentService.addSimulatedPurchase(venta, payment);
      
      Debug.log('✅ New purchase simulation completed!');
      
      // Mostrar mensaje de éxito
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nueva compra simulada agregada exitosamente'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      
    } catch (e) {
      Debug.log('❌ Error simulating purchase: $e');
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al simular compra: ${e.toString()}'),
            backgroundColor: AppColors.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}