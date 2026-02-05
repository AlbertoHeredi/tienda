import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

class CambioClave extends StatelessWidget{
  const CambioClave({super.key});

  @override
  Widget build(BuildContext context) {
    var clave1 = TextEditingController();
    var clave2 = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Text(
              'Cambio contraseña',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Icon(Icons.lock_reset, size: 50,),

            Row(
              children: [
                const Icon(Icons.lock_open_rounded, size: 30),

                Expanded(child:
                TextField(
                  controller: clave1,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: 'Nueva contraseña',
                    border: OutlineInputBorder(),
                  ),
                ),
                ),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.lock_open_rounded, size: 30),

                Expanded(child:
                TextField(
                  controller: clave2,
                  decoration: const InputDecoration(
                    hintText: 'Repetir nueva contraseña',
                    border: OutlineInputBorder(),
                  ),
                ),
                ),
              ],
            ),

            SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton(
                onPressed: () {
                  if(clave1.text == "" && clave2.text == ""){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar( content: Text("Ingrese una contraseña"),
                      ),
                    );
                    return;
                  }

                  if(clave1.text == clave2.text){
                    Navigator.pushReplacementNamed(
                      context,
                      Rutas.home,
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar( content: Text("Las contraseñas no coinciden"),
                    ),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center, // centra texto + icono
                  children: [
                    Text('Cambiar contraseña'),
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