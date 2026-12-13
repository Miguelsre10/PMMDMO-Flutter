import 'package:flutter/material.dart';

class MyApp3 extends StatelessWidget {
  const MyApp3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EJEMPLO GUIADO 1',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const SelectorCantidad(title: 'EJEMPLO GUIADO 1 - '),
    );
  }
}

class SelectorCantidad extends StatefulWidget {
  const SelectorCantidad({super.key, required this.title});
  final String title;

  @override
  State<SelectorCantidad> createState() => _SelectorCantidadState();
}

class _SelectorCantidadState extends State<SelectorCantidad> {
  int cantidad = 0;
  final int precio = 12;
  int total = 0;

  void decrementar() {
    setState(() {
      cantidad--;
      total = cantidad*precio;
    });
  }

  void incrementar() {
    setState(() {
      cantidad++;
      total = cantidad*precio;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        leading: Text("$cantidad",),
      ),
      body: Center(
        child: Column(
          children: [
            FilaCantidad(cantidad: cantidad, incrementar: incrementar, decrementar: decrementar),
            FilaTotal(precio: precio, total: total)
          ],
        ),
      ),
    );
  }
}

class FilaTotal extends StatelessWidget {
  const new({
    super.key,
    required this.precio,
    required this.total,
  });

  final int precio;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Precio de la entrada $precio"),
        Container(
          color: Color.fromARGB(255, 232, 232, 252),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Resumen", style: TextStyle(fontSize: 18, color: Colors.blue),),
                Text("Precio: $total€", style: TextStyle(fontSize: 28, color: Color.fromARGB(255, 50, 50, 255)),)
              ],
            ),
          ),
        )
      ],
    );
  }
}

class FilaCantidad extends StatelessWidget {
  const new({
    super.key,
    required this.cantidad,
    required this.incrementar,
    required this.decrementar
  });

  final int cantidad;
  final VoidCallback incrementar;
  final VoidCallback decrementar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: decrementar, icon: Icon(Icons.remove)),
        Text('$cantidad', style: TextStyle(fontWeight: FontWeight.bold),),
        IconButton(onPressed: incrementar, icon: Icon(Icons.add)),
      ],
    );
  }
}
