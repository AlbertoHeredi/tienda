
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tienda/ui/view_models/home_viewmodel.dart';
import 'package:tienda/ui/widgets/item_tienda.dart';


import '../main.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final homevm = HomeViewmodel();
    final listaItems = homevm.getItemProducto();


    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Text(
                    'Productos',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                          context,
                          Rutas.login
                      );
                    },
                    child: const Text('Cerrar sesión'),
                  ),
                ],
              ),
              ...listaItems.map((e) => ItemTienda(item: e))
              //)),
            ],
          ),
        ),
      ),
    );
  }
}