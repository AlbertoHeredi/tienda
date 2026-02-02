import 'package:flutter/material.dart';

import '../main.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Text(
              'Inicio de Sesión',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Icon(Icons.person, size: 50,),

            Row(
              children: [
                const Icon(Icons.person_outline, size: 30),
                const
                Expanded(child:
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Usuario',
                    border: OutlineInputBorder(),
                  ),
                ),
                ),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.lock_open_outlined, size: 30),
                const
                Expanded(child:
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Contraseña',
                    border: OutlineInputBorder(),
                  ),
                ),
                ),
              ],
            ),

            SizedBox(
              width: double.infinity, // ocupa todo el ancho disponible
              height: 46,
              child: FilledButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    Rutas.clave,
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center, // centra texto + icono
                  children: [
                    Text('Ingresar'),
                    SizedBox(width: 8), // espacio entre texto e ícono
                    Icon(Icons.login_outlined),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}