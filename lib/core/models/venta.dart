import 'package:boutique_app/core/models/cart_item.dart';

enum EstadoVenta {
  pendiente('Pendiente'),
  enCamino('En camino'),
  entregado('Entregado'),
  cancelado('Cancelado');

  const EstadoVenta(this.displayName);
  final String displayName;
}

class Venta {
  final int? id;
  final String clienteId; // ID temporal del cliente
  final String numeroVenta; // Número de pedido único
  final List<CartItem> productos;
  final double subtotal;
  final double impuestos;
  final double total;
  final DateTime fechaVenta;
  final EstadoVenta estado; // pendiente, en_camino, entregado, cancelado
  final String? notasAdicionales;
  final String? direccionEntrega;

  Venta({
    this.id,
    required this.clienteId,
    required this.numeroVenta,
    required this.productos,
    required this.subtotal,
    required this.impuestos,
    required this.total,
    required this.fechaVenta,
    this.estado = EstadoVenta.pendiente,
    this.notasAdicionales,
    this.direccionEntrega,
  });

  // Para convertir a base de datos
  Map<String, dynamic> toDatabase() {
    return {
      'id': id,
      'cliente_id': clienteId,
      'numero_venta': numeroVenta,
      'subtotal': subtotal,
      'impuestos': impuestos,
      'total': total,
      'fecha_venta': fechaVenta.toIso8601String(),
      'estado': estado.name,
      'notas_adicionales': notasAdicionales,
      'direccion_entrega': direccionEntrega,
    };
  }

  // Para obtener detalle_venta separadamente
  List<Map<String, dynamic>> getDetalleVenta() {
    return productos.map((item) {
      final detalle = item.toDetalleVenta();
      detalle['venta_id'] = id; // Se asigna después de crear la venta
      return detalle;
    }).toList();
  }

  // Factory para crear desde base de datos
  factory Venta.fromDatabase(Map<String, dynamic> json, List<CartItem> productos) {
    return Venta(
      id: json['id'],
      clienteId: json['cliente_id'],
      numeroVenta: json['numero_venta'] ?? 'ORD-${json['id']}',
      productos: productos,
      subtotal: (json['subtotal'] as num).toDouble(),
      impuestos: (json['impuestos'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      fechaVenta: DateTime.parse(json['fecha_venta']),
      estado: EstadoVenta.values.firstWhere(
        (e) => e.name == (json['estado'] ?? 'pendiente'),
        orElse: () => EstadoVenta.pendiente,
      ),
      notasAdicionales: json['notas_adicionales'],
      direccionEntrega: json['direccion_entrega'],
    );
  }

  Venta copyWith({
    int? id,
    String? clienteId,
    String? numeroVenta,
    List<CartItem>? productos,
    double? subtotal,
    double? impuestos,
    double? total,
    DateTime? fechaVenta,
    EstadoVenta? estado,
    String? notasAdicionales,
    String? direccionEntrega,
  }) {
    return Venta(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      numeroVenta: numeroVenta ?? this.numeroVenta,
      productos: productos ?? this.productos,
      subtotal: subtotal ?? this.subtotal,
      impuestos: impuestos ?? this.impuestos,
      total: total ?? this.total,
      fechaVenta: fechaVenta ?? this.fechaVenta,
      estado: estado ?? this.estado,
      notasAdicionales: notasAdicionales ?? this.notasAdicionales,
      direccionEntrega: direccionEntrega ?? this.direccionEntrega,
    );
  }
}