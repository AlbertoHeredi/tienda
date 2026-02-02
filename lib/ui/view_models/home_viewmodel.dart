
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../domain/item_producto.dart';



class HomeViewmodel {
  List<ItemProducto> productos = [];

  List<ItemProducto> getItemProducto() {
    for(var i = 0; i < 10; i++){
      productos.add(ItemProducto(titulo: "Producto ${i}", descripcion: "Descripcion ${i}", imagenUrl: "https://picsum.photos/seed/backpack/120"));
    }
    return productos;
  }
}