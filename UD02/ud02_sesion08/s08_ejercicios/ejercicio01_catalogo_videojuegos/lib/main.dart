import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: InicioPage(), debugShowCheckedModeBanner: false),
  );
}

class Videojuego {
  final String titulo;
  final String plataforma;
  final String genero;

  Videojuego({
    required this.titulo,
    required this.plataforma,
    required this.genero,
  });
}

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  String busqueda = '';
  String mensaje = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biblioteca')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                //mostrarFormulario(null);
              },
              child: const Text('Añadir Videojuego'),
            ),
            Text(mensaje),
          ],
        ),
      ),
    );
  }
}
