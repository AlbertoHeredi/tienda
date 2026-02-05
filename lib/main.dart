import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tienda/data/app_database.dart';
import 'package:tienda/data/producto_repository.dart';
import 'package:tienda/data/venta_repository.dart';
import 'package:tienda/ui/view/home.dart';
import 'package:tienda/ui/view/login.dart';
import 'package:tienda/ui/view/ventas.dart';
import 'package:tienda/ui/view_models/home_viewmodel.dart';
import 'package:tienda/ui/view_models/venta_viewmodel.dart';

void main() {
  final database = AppDatabase.instance;
  final productoRepository = ProductoRepository(database);
  final ventaRepository = VentaRepository(database, productoRepository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewmodel(productoRepository)),
        ChangeNotifierProvider(create: (_) => VentaViewmodel(ventaRepository)),
      ],
      child: const TiendaApp(),
    ),
  );
}

class TiendaApp extends StatelessWidget {
  const TiendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Rutas.login,
      routes: {
        Rutas.login: (_) => const Login(),
        Rutas.home: (_) => const Home(),
        Rutas.ventas: (_) => const VentasPage(),
      },
    );
  }
}

class Rutas {
  static const login = '/login';
  static const home = '/home';
  static const ventas = '/ventas';
}
