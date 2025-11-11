enum PaymentMethod {
  efectivo('Efectivo'),
  transferencia('Transferencia'),
  tarjeta('Tarjeta');

  const PaymentMethod(this.displayName);
  final String displayName;
}

class Payment {
  final int? id;
  final int ventaId;
  final PaymentMethod metodoPago;
  final double monto;
  final String? notaAdicional;
  final String? direccionEntrega;
  final DateTime fechaPago;
  final String estado; // pendiente, completado, cancelado

  Payment({
    this.id,
    required this.ventaId,
    required this.metodoPago,
    required this.monto,
    this.notaAdicional,
    this.direccionEntrega,
    required this.fechaPago,
    this.estado = 'pendiente',
  });

  // Para convertir a base de datos
  Map<String, dynamic> toDatabase() {
    return {
      'id': id,
      'venta_id': ventaId,
      'metodo_pago': metodoPago.name,
      'monto': monto,
      'nota_adicional': notaAdicional,
      'direccion_entrega': direccionEntrega,
      'fecha_pago': fechaPago.toIso8601String(),
      'estado': estado,
    };
  }

  // Factory para crear desde base de datos
  factory Payment.fromDatabase(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      ventaId: json['venta_id'],
      metodoPago: PaymentMethod.values.firstWhere(
        (method) => method.name == json['metodo_pago'],
        orElse: () => PaymentMethod.efectivo,
      ),
      monto: (json['monto'] as num).toDouble(),
      notaAdicional: json['nota_adicional'],
      direccionEntrega: json['direccion_entrega'],
      fechaPago: DateTime.parse(json['fecha_pago']),
      estado: json['estado'] ?? 'pendiente',
    );
  }

  Payment copyWith({
    int? id,
    int? ventaId,
    PaymentMethod? metodoPago,
    double? monto,
    String? notaAdicional,
    String? direccionEntrega,
    DateTime? fechaPago,
    String? estado,
  }) {
    return Payment(
      id: id ?? this.id,
      ventaId: ventaId ?? this.ventaId,
      metodoPago: metodoPago ?? this.metodoPago,
      monto: monto ?? this.monto,
      notaAdicional: notaAdicional ?? this.notaAdicional,
      direccionEntrega: direccionEntrega ?? this.direccionEntrega,
      fechaPago: fechaPago ?? this.fechaPago,
      estado: estado ?? this.estado,
    );
  }
}