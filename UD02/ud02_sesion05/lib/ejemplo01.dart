import 'package:flutter/material.dart';

//si ponemos el widget dinamico en el body
//solo el appbar no es dinamico
// por ejemplo: el cantidad no se podria mostrar en el appbar
//body: const SelectorCantidad(),

class MyApp1 extends StatelessWidget {
  const MyApp1({super.key});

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

  void decrementar() {
    setState(() {
      cantidad--;
    });
  }

  void incrementar() {
    setState(() {
      cantidad++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        leading: Text("$cantidad"),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: decrementar, icon: Icon(Icons.remove)),
            Text('$cantidad'),
            IconButton(onPressed: incrementar, icon: Icon(Icons.add)),
          ],
        ),
      ),
    );
  }
}
