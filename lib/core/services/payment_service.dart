import 'dart:convert';
import '../utils/debug.dart';
import 'package:flutter/foundation.dart';
import 'package:boutique_app/core/models/payment.dart';
import 'package:boutique_app/core/models/venta.dart';
import 'package:boutique_app/core/models/cart_item.dart';
import 'package:boutique_app/core/services/cart_service.dart';
import 'package:boutique_app/core/services/auth_service.dart';

class PaymentService extends ChangeNotifier {
  static final PaymentService _instance = PaymentService._internal();
  factory PaymentService() => _instance;

  // Simulación de base de datos
  final List<Venta> _ventas = [];
  final List<Payment> _pagos = [];
  
  // Referencia al servicio de autenticación
  final AuthService _authService = AuthService();
  
  PaymentService._internal() {
    Debug.log('🏗️ Initializing PaymentService singleton...');
    // Asegurar que hay un cliente activo
    _authService.ensureClienteActive();
    // Generar datos de muestra inmediatamente
    _initializeSampleData();
  }
  
  // Estado actual del proceso de pago
  Venta? _currentVenta;
  Payment? _currentPayment;
  bool _isProcessing = false;

  // Getters
  List<Venta> get ventas => List.unmodifiable(_ventas);
  List<Payment> get pagos => List.unmodifiable(_pagos);
  Venta? get currentVenta => _currentVenta;
  Payment? get currentPayment => _currentPayment;
  bool get isProcessing => _isProcessing;

  // Crear venta desde carrito
  Future<Venta> createVentaFromCart(CartService cartService, {String? notasAdicionales}) async {
    if (cartService.isEmpty) {
      throw Exception('El carrito está vacío');
    }

    _isProcessing = true;
    notifyListeners();

    try {
      // Simular delay de red
      await Future.delayed(const Duration(milliseconds: 500));

      // Crear la venta
      final ventaId = DateTime.now().millisecondsSinceEpoch;
      
      // Asegurar que hay un cliente activo y usar su ID
      _authService.ensureClienteActive();
      final clienteId = _authService.getDefaultClienteId();
      
      final venta = Venta(
        id: ventaId, // ID temporal
        clienteId: clienteId, // Usar el ID del cliente autenticado
        numeroVenta: 'ORD-${DateTime.now().year}${DateTime.now().month.toString().padLeft(2, '0')}${DateTime.now().day.toString().padLeft(2, '0')}-${ventaId.toString().substring(ventaId.toString().length - 4)}',
        productos: List.from(cartService.items),
        subtotal: cartService.subtotal,
        impuestos: cartService.taxes,
        total: cartService.total,
        fechaVenta: DateTime.now(),
        estado: EstadoVenta.pendiente,
        notasAdicionales: notasAdicionales,
        direccionEntrega: null, // Se asigna en el pago
      );

      _currentVenta = venta;
      _ventas.add(venta);

      Debug.log('🛒 NEW ORDER CREATED:');
      Debug.log('   Order ID: ${venta.id}');
      Debug.log('   Client ID: ${venta.clienteId}');
      Debug.log('   Order Number: ${venta.numeroVenta}');
      Debug.log('   Total: \$${venta.total}');
      Debug.log('   Products: ${venta.productos.length}');
      Debug.log('   Total orders now: ${_ventas.length}');

      if (kDebugMode) {
        Debug.log('Venta creada: ${jsonEncode(venta.toDatabase())}');
        Debug.log('Detalle venta: ${jsonEncode(venta.getDetalleVenta())}');
      }

      _isProcessing = false;
      notifyListeners();

      return venta;
    } catch (e) {
      _isProcessing = false;
      notifyListeners();
      rethrow;
    }
  }

  // Procesar pago
  Future<Payment> processPayment({
    required Venta venta,
    required PaymentMethod metodoPago,
    String? notaAdicional,
    String? direccionEntrega,
  }) async {
    _isProcessing = true;
    notifyListeners();

    try {
      // Simular delay de procesamiento
      await Future.delayed(const Duration(milliseconds: 1000));

      // Crear el pago
      final payment = Payment(
        id: DateTime.now().millisecondsSinceEpoch,
        ventaId: venta.id!,
        metodoPago: metodoPago,
        monto: venta.total,
        notaAdicional: notaAdicional,
        direccionEntrega: direccionEntrega,
        fechaPago: DateTime.now(),
        estado: 'completado',
      );

      _currentPayment = payment;
      _pagos.add(payment);

      // Actualizar estado de la venta y dirección
      final ventaIndex = _ventas.indexWhere((v) => v.id == venta.id);
      if (ventaIndex >= 0) {
        _ventas[ventaIndex] = venta.copyWith(
          estado: EstadoVenta.enCamino,
          direccionEntrega: direccionEntrega,
        );
        
        Debug.log('💳 PAYMENT PROCESSED:');
        Debug.log('   Payment ID: ${payment.id}');
        Debug.log('   Order updated to: En Camino');
        Debug.log('   Total payments now: ${_pagos.length}');
      }

      if (kDebugMode) {
        Debug.log('Pago procesado: ${jsonEncode(payment.toDatabase())}');
      }

      _isProcessing = false;
      notifyListeners();

      return payment;
    } catch (e) {
      _isProcessing = false;
      notifyListeners();
      rethrow;
    }
  }

  // Confirmar pago completo (venta + pago + limpiar carrito)
  Future<Map<String, dynamic>> confirmPayment({
    required CartService cartService,
    required PaymentMethod metodoPago,
    String? notaAdicional,
    String? direccionEntrega,
    String? notasVenta,
  }) async {
    try {
      // 1. Crear la venta
      final venta = await createVentaFromCart(
        cartService,
        notasAdicionales: notasVenta,
      );

      // 2. Procesar el pago
      final payment = await processPayment(
        venta: venta,
        metodoPago: metodoPago,
        notaAdicional: notaAdicional,
        direccionEntrega: direccionEntrega,
      );

      // 3. Limpiar el carrito local
      cartService.clearCart();

      // 4. Preparar datos de confirmación
      final confirmationData = {
        'venta': venta.toDatabase(),
        'pago': payment.toDatabase(),
        'detalle_venta': venta.getDetalleVenta(),
        'success': true,
        'message': 'Pago procesado exitosamente',
      };

      // Limpiar estado actual
      _currentVenta = null;
      _currentPayment = null;

      return confirmationData;
    } catch (e) {
      _isProcessing = false;
      notifyListeners();
      
      return {
        'success': false,
        'message': 'Error al procesar el pago: ${e.toString()}',
      };
    }
  }

  // Obtener historial de pedidos (ventas del usuario)
  List<Venta> getUserOrders(String clienteId) {
    final orders = _ventas.where((venta) => venta.clienteId == clienteId).toList()
      ..sort((a, b) => b.fechaVenta.compareTo(a.fechaVenta));
    
    Debug.log('🔍 Getting orders for client: $clienteId');
    Debug.log('   Total ventas in service: ${_ventas.length}');
    Debug.log('   Orders found for client: ${orders.length}');
    
    return orders;
  }

  // Método para forzar regeneración de datos (útil para debugging)
  void forceRegenerate() {
    _ventas.clear();
    _pagos.clear();
    _generateSampleData();
    notifyListeners();
  }

  // Getter para verificar si hay datos
  bool get hasData => _ventas.isNotEmpty;

  // Getter para obtener el número total de ventas
  int get totalVentas => _ventas.length;

  // Método para asegurar que siempre hay datos de ejemplo
  void ensureSampleData() {
    if (_ventas.isEmpty) {
      Debug.log('🔄 No data found, generating sample data...');
      _generateSampleData();
    }
  }

  // Método para agregar una venta simulada (para testing)
  void addSimulatedPurchase(Venta venta, Payment payment) {
    _ventas.add(venta);
    _pagos.add(payment);
    notifyListeners();
    
    Debug.log('💫 Simulated purchase added:');
    Debug.log('   Order: ${venta.numeroVenta}');
    Debug.log('   Client: ${venta.clienteId}');
    Debug.log('   Total: \$${venta.total}');
    Debug.log('   Total orders now: ${_ventas.length}');
  }

  // Debug: Mostrar todos los datos disponibles
  void debugShowAllData() {
    Debug.log('🔍 === PAYMENT SERVICE DEBUG INFO ===');
    Debug.log('   Total Ventas: ${_ventas.length}');
    Debug.log('   Total Pagos: ${_pagos.length}');
    Debug.log('   Ventas details:');
    for (var i = 0; i < _ventas.length; i++) {
      final venta = _ventas[i];
      Debug.log('     [$i] ID: ${venta.id}');
      Debug.log('         Cliente: ${venta.clienteId}');
      Debug.log('         Número: ${venta.numeroVenta}');
      Debug.log('         Estado: ${venta.estado.name}');
      Debug.log('         Total: \$${venta.total}');
      Debug.log('         Productos: ${venta.productos.length}');
    }
    Debug.log('🔍 === END DEBUG INFO ===\n');
  }

  // Obtener detalles de un pedido específico
  Map<String, dynamic> getOrderDetails(int ventaId) {
    final venta = _ventas.firstWhere(
      (v) => v.id == ventaId,
      orElse: () => throw Exception('Venta no encontrada'),
    );

    final pago = _pagos.firstWhere(
      (p) => p.ventaId == ventaId,
      orElse: () => throw Exception('Pago no encontrado'),
    );

    return {
      'venta': venta,
      'pago': pago,
      'detalle_venta': venta.getDetalleVenta(),
    };
  }

  // Cancelar pago en progreso
  void cancelPayment() {
    _currentVenta = null;
    _currentPayment = null;
    _isProcessing = false;
    notifyListeners();
  }

  // Simular carga de datos desde base de datos y crear datos de prueba
  Future<void> loadDataFromDatabase() async {
    Debug.log('🔄 Loading data from database...');
    Debug.log('   Current ventas count: ${_ventas.length}');
    
    // Simular delay de red
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Asegurar que tenemos datos
    if (_ventas.isEmpty) {
      Debug.log('   ⚠️ No data found, generating now...');
      _generateSampleData();
    }
    
    Debug.log('✅ Data loaded: ${_ventas.length} ventas, ${_pagos.length} pagos');
    
    // Mostrar detalles de los datos
    for (var i = 0; i < _ventas.length; i++) {
      final venta = _ventas[i];
      Debug.log('   📦 Order ${i + 1}: ${venta.numeroVenta} (${venta.clienteId}) - ${venta.estado.name}');
    }
  }

  // Inicializar datos de muestra (llamado solo una vez)
  void _initializeSampleData() {
    if (_ventas.isNotEmpty) {
      Debug.log('📦 Sample data already exists: ${_ventas.length} orders');
      return;
    }
    
    Debug.log('🔄 Creating initial sample data...');
    _generateSampleData();
  }

  // Generar datos de prueba para demostrar la funcionalidad
  void _generateSampleData() {
    final now = DateTime.now();
    Debug.log('   → Generating sample orders...');
    
    // Obtener el ID del cliente autenticado
    _authService.ensureClienteActive();
    final clienteId = _authService.getDefaultClienteId();
    final clienteInfo = _authService.getClienteInfo();
    
    Debug.log('   → Using client ID: $clienteId (${clienteInfo['nombre']})');
    
    // Crear productos de muestra para las ventas de prueba
    final sampleItems = [
      CartItem(
        id: 1,
        productId: 1,
        productName: 'Blusa Casual Beige',
        productImage: 'https://via.placeholder.com/300x400/F5F5DC/8B4513?text=Blusa',
        unitPrice: 45.99,
        selectedSize: 'M',
        selectedColor: 'Beige',
        quantity: 1,
      ),
      CartItem(
        id: 2,
        productId: 2,
        productName: 'Vestido Floral Rosa',
        productImage: 'https://via.placeholder.com/300x400/FFB6C1/8B008B?text=Vestido',
        unitPrice: 89.99,
        selectedSize: 'S',
        selectedColor: 'Rosa',
        quantity: 1,
      ),
    ];

    // Venta 1 - Entregada
    final venta1 = Venta(
      id: 1001,
      clienteId: clienteId, // Usar el mismo cliente ID
      numeroVenta: 'ORD-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-1001',
      productos: [sampleItems[0]],
      subtotal: 45.99,
      impuestos: 6.90,
      total: 52.89,
      fechaVenta: now.subtract(const Duration(days: 5)),
      estado: EstadoVenta.entregado,
      notasAdicionales: 'Entregar en horario de oficina',
      direccionEntrega: 'Calle Principal 123, Ciudad, País',
    );

    final payment1 = Payment(
      id: 2001,
      ventaId: 1001,
      metodoPago: PaymentMethod.tarjeta,
      monto: 52.89,
      notaAdicional: 'Pago con tarjeta de crédito',
      direccionEntrega: 'Calle Principal 123, Ciudad, País',
      fechaPago: now.subtract(const Duration(days: 5)),
      estado: 'completado',
    );

    // Venta 2 - En camino
    final venta2 = Venta(
      id: 1002,
      clienteId: clienteId, // Usar el mismo cliente ID
      numeroVenta: 'ORD-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-1002',
      productos: [sampleItems[1]],
      subtotal: 89.99,
      impuestos: 13.50,
      total: 103.49,
      fechaVenta: now.subtract(const Duration(days: 2)),
      estado: EstadoVenta.enCamino,
      direccionEntrega: 'Avenida Central 456, Ciudad, País',
    );

    final payment2 = Payment(
      id: 2002,
      ventaId: 1002,
      metodoPago: PaymentMethod.transferencia,
      monto: 103.49,
      direccionEntrega: 'Avenida Central 456, Ciudad, País',
      fechaPago: now.subtract(const Duration(days: 2)),
      estado: 'completado',
    );

    // Venta 3 - Pendiente
    final venta3 = Venta(
      id: 1003,
      clienteId: clienteId, // Usar el mismo cliente ID
      numeroVenta: 'ORD-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-1003',
      productos: sampleItems,
      subtotal: 135.98,
      impuestos: 20.40,
      total: 156.38,
      fechaVenta: now.subtract(const Duration(hours: 6)),
      estado: EstadoVenta.pendiente,
      direccionEntrega: 'Plaza Mayor 789, Ciudad, País',
    );

    final payment3 = Payment(
      id: 2003,
      ventaId: 1003,
      metodoPago: PaymentMethod.efectivo,
      monto: 156.38,
      notaAdicional: 'Pago contra entrega',
      direccionEntrega: 'Plaza Mayor 789, Ciudad, País',
      fechaPago: now.subtract(const Duration(hours: 6)),
      estado: 'pendiente',
    );

    _ventas.addAll([venta1, venta2, venta3]);
    _pagos.addAll([payment1, payment2, payment3]);
    
    Debug.log('✅ Sample data created: ${_ventas.length} orders, ${_pagos.length} payments');
    Debug.log('   Orders for client "cliente_temp_sample":');
    for (var venta in _ventas) {
      Debug.log('   - ${venta.numeroVenta}: ${venta.estado.name} (\$${venta.total})');
    }
  }
}