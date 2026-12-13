import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp5());
}

/*
class MyApp1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Actividad 1",
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Mi primera app Flutter",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Center(child: Text("Bienvenido a Flutter")),
      ),
    );
  }
}
*/
/*
class MyApp2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad 2",
      home: Scaffold(
        appBar: AppBar(
          
          title: Center(
            child: Text(
              "Mi primera app Flutter Activ 2",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          leading: Icon(Icons.home, color: Colors.white),
          actions: [
            Icon(Icons.info, color: Colors.white),
            Icon(Icons.settings, color: Colors.white),
          ],
          backgroundColor: Colors.blue,
        ),
        body: Center(child: Text("Bienvenido a Flutter")),
      ),
    );
  }
}
*/
/*
class MyApp3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad 3",
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Imagenes en Flutter",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),

          backgroundColor: Colors.blue,
        ),
        body: Center(child: Image.network('https://picsum.photos/600/400')),
      ),
    );
  }
}
*/
/*
class MyApp4 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad 4",
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Tipos de Botones",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: Size(180, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text("Guardar"),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Cancelas",
                  style: TextStyle(color: Colors.blue, fontSize: 16),
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  minimumSize: Size(180, 50),
                  side: BorderSide(color: Colors.blue, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text("Editar"),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.delete, color: Colors.red, size: 40),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/

class MyApp5 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad 5",
      home: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Center(
            child: Text(
              "Producto",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite, color: Colors.red),
            ),
          ],
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Imagen(),
              TxtTitulo(),
              TxtDescripcion(),
              TxtPrecio(),
              Spacer(),
              BtnCarrito(),
            ],
          ),
        ),
      ),
    );
  }
}

class BtnCarrito extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        minimumSize: Size(300, 75),
        iconSize: 36,
        textStyle: TextStyle(fontSize: 26),
      ),
      label: Text("Añadir al carrito"),
      icon: Icon(Icons.shopping_cart),
    );
  }
}

class TxtPrecio extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "12,50€",
        style: TextStyle(fontSize: 32, color: Colors.green),
      ),
    );
  }
}

class TxtDescripcion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Deliciosas galletas de caseras con trocitos de chocolate. Crujientes por fuera y suaves por dentro",
      style: TextStyle(fontSize: 16),
    );
  }
}

class TxtTitulo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Galletas de Chocolate",
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }
}

class Imagen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image(image: NetworkImage('https://picsum.photos/600/400')),
    );
  }
}
