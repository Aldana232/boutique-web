import 'dart:convert';
import '../utils/debug.dart';
import 'package:flutter/foundation.dart';
import 'package:boutique_app/core/models/cart_item.dart';
import 'package:boutique_app/core/models/product.dart';

class CartService extends ChangeNotifier {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final List<CartItem> _items = [];
  
  // Simulación de venta temporal del cliente
  String? _ventaTemporalId;

  List<CartItem> get items => List.unmodifiable(_items);
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.subtotal);
  
  double get taxes => subtotal * 0.15; // 15% de impuestos
  
  double get total => subtotal + taxes;
  
  bool get isEmpty => _items.isEmpty;
  
  bool get isNotEmpty => _items.isNotEmpty;

  // Añadir producto al carrito
  void addProduct({
    required Product product,
    required String selectedSize,
    required String selectedColor,
    int quantity = 1,
  }) {
    // Verificar si ya existe el mismo producto con las mismas características
    final existingIndex = _items.indexWhere(
      (item) => 
        item.productId == product.id &&
        item.selectedSize == selectedSize &&
        item.selectedColor == selectedColor,
    );

    if (existingIndex >= 0) {
      // Si existe, aumentar cantidad
      _items[existingIndex].quantity += quantity;
    } else {
      // Si no existe, añadir nuevo item
      final newItem = CartItem(
        id: DateTime.now().millisecondsSinceEpoch, // ID temporal
        productId: product.id,
        productName: product.name,
        productImage: product.imageUrl,
        unitPrice: product.price,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
        quantity: quantity,
      );
      _items.add(newItem);
    }

    _syncWithVentaTemporal();
    notifyListeners();
  }

  // Actualizar cantidad de un item
  void updateQuantity(int itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }

    final index = _items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      _items[index].quantity = newQuantity;
      _syncWithVentaTemporal();
      notifyListeners();
    }
  }

  // Eliminar item del carrito
  void removeItem(int itemId) {
    _items.removeWhere((item) => item.id == itemId);
    _syncWithVentaTemporal();
    notifyListeners();
  }

  // Limpiar carrito completo
  void clearCart() {
    _items.clear();
    _ventaTemporalId = null;
    notifyListeners();
  }

  // Obtener cantidad de un producto específico
  int getProductQuantity(int productId, String size, String color) {
    final item = _items.firstWhere(
      (item) => 
        item.productId == productId &&
        item.selectedSize == size &&
        item.selectedColor == color,
      orElse: () => CartItem(
        id: 0,
        productId: 0,
        productName: '',
        productImage: '',
        unitPrice: 0,
        selectedSize: '',
        selectedColor: '',
        quantity: 0,
      ),
    );
    return item.quantity;
  }

  // Sincronizar con venta temporal (simulación de base de datos)
  void _syncWithVentaTemporal() {
    // Aquí se haría la sincronización real con la base de datos
    _ventaTemporalId ??= 'venta_temp_${DateTime.now().millisecondsSinceEpoch}';
    
    // Simulación de guardado en detalle_venta
    final detalleVenta = _items.map((item) => item.toDetalleVenta()).toList();
    
    if (kDebugMode) {
      Debug.log('Sincronizando carrito con venta temporal: $_ventaTemporalId');
      Debug.log('Detalle venta: ${jsonEncode(detalleVenta)}');
    }
  }

  // Proceder al pago (preparar datos para envío)
  Map<String, dynamic> prepareCheckoutData() {
    return {
      'venta_temporal_id': _ventaTemporalId,
      'items': _items.map((item) => item.toDetalleVenta()).toList(),
      'subtotal': subtotal,
      'impuestos': taxes,
      'total': total,
      'fecha_creacion': DateTime.now().toIso8601String(),
    };
  }

  // Cargar carrito desde venta temporal (para restaurar sesión)
  void loadFromVentaTemporal(List<Map<String, dynamic>> detalleVentaList) {
    _items.clear();
    for (final detalle in detalleVentaList) {
      _items.add(CartItem.fromDetalleVenta(detalle));
    }
    notifyListeners();
  }
}