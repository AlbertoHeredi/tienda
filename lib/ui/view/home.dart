import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tienda/domain/item_producto.dart';
import 'package:tienda/ui/view/editar_producto.dart';
import 'package:tienda/ui/view_models/home_viewmodel.dart';
import '../../domain/Venta.dart';
import '../view_models/venta_viewmodel.dart';
import '../widgets/item_tienda.dart';
import '../../main.dart';

class Home extends StatefulWidget {

  // final _repo = ProductoRepository(_db)

  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _HomeState();

}

class _HomeState extends State<Home> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<HomeViewmodel>().cargarProductos();
    });
  }
  Future<void> _registrarVenta(BuildContext context, ItemProducto producto) async {
    final cantidadController = TextEditingController();

    final cantidad = await showDialog<int>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Registrar venta de ${producto.titulo}"),
        content: TextField(
          controller: cantidadController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Cantidad",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              final valor = int.tryParse(cantidadController.text.trim());
              Navigator.pop(context, valor);
            },
            child: const Text("Confirmar"),
          ),
        ],
      ),
    );

    if (cantidad != null && cantidad > 0) {
      final total = producto.precio * cantidad;
      final venta = Venta(
        producto: producto,
        cantidad: cantidad,
        total: total,
      );

      // Usamos el ViewModel de ventas
      final ventaVm = context.read<VentaViewmodel>();
      await ventaVm.registrarVenta(venta);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Venta registrada: ${producto.titulo} x$cantidad")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // final homevm = HomeViewmodel();
    // final listaItems = homevm.getItemProductos();

    final homevm = context.watch<HomeViewmodel>();

    return Scaffold(
        appBar: AppBar(
          title: const Text('Lista Productos'),
          actions: [
            IconButton(
              icon: const Icon(Icons.receipt_long),
              onPressed: () {
                Navigator.pushNamed(context, Rutas.ventas);
              },
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, Rutas.login);
              },
              child: const Text('Cerrar sesión'),
            ),
          ],
        ),


        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final itemCreado = await Navigator.push<ItemProducto>(
              context,
              MaterialPageRoute(
                builder: (_) => EditarProducto(currentItem: null),
              ),
            );

            if (itemCreado != null) {
              await homevm.agregarProducto(itemCreado);
              print("Items en VM: ${homevm.items.length} xxxx");
              await homevm.cargarProductos();
            }

            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (_) => EditarProducto(currentItem: null),
            //   ),
            // );
          },
          child: const Icon(Icons.add),
        ),

        body: _getBody(context, homevm)
    );
  }

  Widget _getBody(BuildContext context, HomeViewmodel homevm) {
    final listaItems = homevm.items;
    if (homevm.items.isEmpty) {
      return Center(
        child: Text('No hay productos'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: listaItems.length,
      itemBuilder: (context, index) {
        // return ItemTienda(item: listaItems[index]);
        var currentItem = listaItems[index];
        return ListTile(
          key: ValueKey(currentItem.id ?? index),
          leading: Image.network(
            currentItem.urlImagen,
            width: 56,
            height: 56,
          ),
          title: Text(
            currentItem.titulo,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(currentItem.descripcion),
              const SizedBox(height: 4),
              Text(
                "Precio: \Bs${currentItem.precio.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () async {
            showModalBottomSheet(
              context: context,
              builder: (_) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.edit),
                    title: const Text("Editar producto"),
                    onTap: () async {
                      Navigator.pop(context);
                      final itemEditado = await Navigator.push<ItemProducto>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditarProducto(currentItem: currentItem),
                        ),
                      );
                      if (itemEditado != null) {
                        await homevm.actualizarProducto(itemEditado);
                      }
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.shopping_cart),
                    title: const Text("Registrar venta"),
                    onTap: () async {
                      Navigator.pop(context);
                      await _registrarVenta(context, currentItem);
                    },
                  ),
                ],
              ),
            );
          },

        );
      },
    );
  }
}
// class Home extends StatelessWidget {
//   const Home({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homevm = HomeViewmodel();
//     final listaItems = homevm.getItemProductos();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Lista Productos'),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pushReplacementNamed(context, Rutas.login);
//             },
//             child: const Text('Cerrar sesion'),
//           ),
//         ],
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => EditarProducto(currentItem: null),
//             ),
//           );
//         },
//         child: const Icon(Icons.add),
//       ),
//
//       body: ListView.builder(
//         padding: const EdgeInsets.all(24),
//         itemCount: listaItems.length,
//         itemBuilder: (context, index) {
//           // return ItemTienda(item: listaItems[index]);
//           var currentItem = listaItems[index];
//           return ListTile(
//             leading: Image.network(
//               currentItem.urlImagen,
//               width: 56,
//               height: 56,
//             ),
//             title: Text(
//               currentItem.titulo,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             subtitle: Text(
//               currentItem.descripcion,
//             ),
//             trailing: const Icon(Icons.chevron_right),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => EditarProducto(currentItem: currentItem),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
