import 'package:flutter/material.dart';

import 'cambio_clave.dart';
import 'home.dart';
import 'login.dart';

void main() {
  runApp(const tienda());
}

class tienda extends StatelessWidget {
  const tienda({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: Login(),
      initialRoute: Rutas.login,
      routes: {
        Rutas.login: (_) => const Login(),
        Rutas.home: (_) => const Home(),
        Rutas.clave: (_) => const CambioClave()
      },
    );
  }
}

class Rutas {
  static const login = '/login';
  static const home = '/home';
  static const clave = '/cambio_clave';
}
