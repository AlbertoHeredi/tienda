import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tienda/ui/view_models/venta_viewmodel.dart';

class VentasPage extends StatefulWidget {
  const VentasPage({super.key});

  @override
  State<VentasPage> createState() => _VentasPageState();
}

class _VentasPageState extends State<VentasPage> {
  @override
  void initState() {
    super.initState();
    // cargar ventas al entrar en la pantalla
    Future.microtask(() {
      context.read<VentaViewmodel>().cargarVentas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<VentaViewmodel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Ventas")),
      body: vm.ventas.isEmpty
          ? const Center(child: Text("No hay ventas registradas"))
          : ListView.builder(
        itemCount: vm.ventas.length,
        itemBuilder: (_, index) {
          final venta = vm.ventas[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: Text("${venta.producto.titulo} x${venta.cantidad}"),
              subtitle: Text("Total: \Bs${venta.total.toStringAsFixed(2)}"),
            ),
          );
        },
      ),
    );
  }
}
