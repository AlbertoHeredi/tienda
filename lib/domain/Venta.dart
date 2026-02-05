import 'package:flutter/foundation.dart';
import 'item_producto.dart';

@immutable
class Venta {
  final int? id;
  final ItemProducto producto;
  final int cantidad;
  final double total;

  const Venta({
    this.id,
    required this.producto,
    required this.cantidad,
    required this.total,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'producto_id': producto.id,
      'cantidad': cantidad,
      'total': total,
    };
  }

  factory Venta.fromMap(Map<String, Object?> map, ItemProducto producto) {
    return Venta(
      id: map['id'] as int?,
      producto: producto,
      cantidad: map['cantidad'] as int,
      total: (map['total'] as num).toDouble(),
    );
  }
}
