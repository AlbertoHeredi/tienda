
import 'package:flutter/cupertino.dart';
import 'package:tienda/domain/item_producto.dart';

import '../../data/producto_repository.dart';

class HomeViewmodel extends ChangeNotifier {

  final ProductoRepository _repository;

  HomeViewmodel(this._repository);

  List<ItemProducto> _items = [];

  List<ItemProducto> get items => _items;

  Future<void> cargarProductos() async {
    _items = await _repository.getAll();
    notifyListeners();
  }

  Future<void> agregarProducto(ItemProducto nuevoItem) async {
    await _repository.insert(nuevoItem);
    _items = await _repository.getAll();
    notifyListeners();
  }
  Future<void> actualizarProducto(ItemProducto item) async {
    try {
      // Llamamos al repositorio para actualizar en la BD
      await _repository.update(item);

      // Actualizamos la lista en memoria
      final index = _items.indexWhere((p) => p.id == item.id);
      if (index != -1) {
        _items[index] = item;
      }

      notifyListeners();
    } catch (e) {
      debugPrint("Error al actualizar producto: $e");
    }
  }


//PRUEBAS CON HARDCODE
// List<ItemProducto> getItemProductos() {
//   return [
//     ItemProducto(
//       titulo: 'Producto 1',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/coffee/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 2',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 3',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/backpack/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 4',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 5',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 6',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 7',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 8',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 9',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 10',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 11',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 12',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//     ItemProducto(
//       titulo: 'Producto 13',
//       descripcion: 'Producto de la tienda online santa cruz productos',
//       urlImagen: 'https://picsum.photos/seed/headphones/120',
//     ),
//   ];
// }
}