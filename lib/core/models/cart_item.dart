class CartItem {
  final int id;
  final int productId;
  final String productName;
  final String productImage;
  final double unitPrice;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.unitPrice,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  double get subtotal => unitPrice * quantity;

  // Para convertir a detalle_venta de la base de datos
  Map<String, dynamic> toDetalleVenta() {
    return {
      'producto_id': productId,
      'cantidad': quantity,
      'precio_unitario': unitPrice,
      'subtotal': subtotal,
      'talla': selectedSize,
      'color': selectedColor,
    };
  }

  // Factory para crear desde detalle_venta
  factory CartItem.fromDetalleVenta(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? 0,
      productId: json['producto_id'],
      productName: json['producto_nombre'] ?? '',
      productImage: json['producto_imagen'] ?? '',
      unitPrice: (json['precio_unitario'] as num).toDouble(),
      selectedSize: json['talla'] ?? '',
      selectedColor: json['color'] ?? '',
      quantity: json['cantidad'],
    );
  }

  CartItem copyWith({
    int? id,
    int? productId,
    String? productName,
    String? productImage,
    double? unitPrice,
    String? selectedSize,
    String? selectedColor,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      unitPrice: unitPrice ?? this.unitPrice,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedColor: selectedColor ?? this.selectedColor,
      quantity: quantity ?? this.quantity,
    );
  }
}