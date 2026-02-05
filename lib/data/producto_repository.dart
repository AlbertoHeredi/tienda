import 'package:flutter/cupertino.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tienda/data/app_database.dart';
import 'package:tienda/domain/item_producto.dart';

class ProductoRepository {

  final AppDatabase _db;

  ProductoRepository(this._db);

  Future<List<ItemProducto>> getAll() async {
    final database = await _db.database;
    final result = await database.query('productos');

    return result.map((row) => ItemProducto.fromMap(row)).toList();
  }

  Future<int> insert(ItemProducto item) async {
    final database = await _db.database;
    return database.insert('productos', item.toMap()..remove('id'));
  }

  Future<int> update(ItemProducto item) async {
    final database = await _db.database;
    return database.update(
      'productos',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }


}