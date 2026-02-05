import 'package:flutter/foundation.dart';

@immutable
class ItemProducto {
  final int? id;
  final String titulo;
  final String descripcion;
  final String urlImagen;
  final double precio;

  const ItemProducto({
    this.id,
    required this.titulo,
    required this.descripcion,
    required this.urlImagen,
    required this.precio,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'url_imagen': urlImagen,
      'precio': precio,
    };
  }

  factory ItemProducto.fromMap(Map<String, Object?> map) {
    return ItemProducto(
      id: map['id'] != null ? map['id'] as int : null,
      titulo: map['titulo']?.toString() ?? '',
      descripcion: map['descripcion']?.toString() ?? '',
      urlImagen: map['url_imagen']?.toString() ?? '',
      precio: (map['precio'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

