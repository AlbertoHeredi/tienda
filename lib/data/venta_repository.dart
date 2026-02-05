import 'package:sqflite/sqflite.dart';
import 'package:tienda/data/app_database.dart';
import 'package:tienda/domain/Venta.dart';
import 'package:tienda/domain/item_producto.dart';
import 'producto_repository.dart';

class VentaRepository {
  final AppDatabase _db;
  final ProductoRepository _productoRepo;

  VentaRepository(this._db, this._productoRepo);

  Future<int> insert(Venta venta) async {
    final database = await _db.database;
    return database.insert('ventas', venta.toMap()..remove('id'));
  }

  Future<List<Venta>> getAll() async {
    final database = await _db.database;
    final result = await database.query('ventas');

    // obtener todos los productos
    final productos = await _productoRepo.getAll();

    return result.map((row) {
      final producto = productos.firstWhere(
            (p) => p.id == row['producto_id'],
        orElse: () => ItemProducto(
          id: row['producto_id'] as int,
          titulo: 'Producto eliminado',
          descripcion: '',
          urlImagen: '',
          precio: (row['total'] as num).toDouble(),
        ),
      );

      return Venta.fromMap(row, producto);
    }).toList();
  }

}
