
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tienda/domain/item_producto.dart';
import 'package:tienda/ui/view/home.dart';

import '../../main.dart';

class EditarProducto extends StatefulWidget {


  final ItemProducto? currentItem;

  const EditarProducto({super.key, this.currentItem});

  @override
  State<StatefulWidget> createState() => _EditarProductoState();
}

class _EditarProductoState extends State<EditarProducto> {

  late final TextEditingController tituloController;
  late final TextEditingController descripcionController;
  late final TextEditingController urlController;
  late final TextEditingController precioController;

  @override
  void initState() {
    super.initState();
    tituloController = TextEditingController(text: widget.currentItem?.titulo ?? '');
    descripcionController = TextEditingController(text: widget.currentItem?.descripcion ?? '');
    urlController = TextEditingController(text: widget.currentItem?.urlImagen ?? '');
    precioController = TextEditingController(
      text: widget.currentItem?.precio.toString() ?? '',
    );
  }

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    urlController.dispose();
    precioController.dispose();
    super.dispose();
  }


  void _guardar() {
    final itemCreado = ItemProducto(
      id: widget.currentItem?.id,
      titulo: tituloController.text.trim(),
      descripcion: descripcionController.text.trim(),
      urlImagen: urlController.text.trim(),
      precio: double.tryParse(precioController.text.trim()) ?? 0.0,
    );

    // Navigator.pushReplacementNamed(context, Rutas.home);

    Navigator.pop(context, itemCreado);

    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => Home(),
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: tituloController,
              decoration: InputDecoration(
                labelText: 'Titulo',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descripcionController,
              decoration: InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            TextField(
              controller: urlController,
              decoration: InputDecoration(
                labelText: 'URL (imagen)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton(
                onPressed: () {
                  _guardar();
                },
                child: Text('Guardar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}