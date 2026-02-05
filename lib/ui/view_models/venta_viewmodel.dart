import 'package:flutter/foundation.dart';
import 'package:tienda/domain/Venta.dart';
import '../../data/venta_repository.dart';
import 'package:tienda/domain/Venta.dart';

class VentaViewmodel extends ChangeNotifier {
  final VentaRepository _repository;

  VentaViewmodel(this._repository);

  List<Venta> _ventas = [];
  List<Venta> get ventas => _ventas;

  Future<void> cargarVentas() async {
    _ventas = await _repository.getAll();
    notifyListeners();
  }

  Future<void> registrarVenta(Venta venta) async {
    await _repository.insert(venta);
    _ventas.add(venta);
    notifyListeners();
  }
}
