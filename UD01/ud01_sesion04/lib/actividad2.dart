import 'package:flutter/material.dart';

class Actividad2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad 2",
      home: Scaffold(
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Center(
            child: Text(
              "Detalles del producto",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          leading: Icon(Icons.arrow_back, color: Colors.white),
          actions: [Padding(
            padding: const EdgeInsets.only(right:18.0),
            child: Icon(Icons.favorite_border, color: Colors.white),
          )],
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Center(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(image: NetworkImage('https://picsum.photos/600/400')),
                NombreValoracion(),
                Descripcion(),
                Text("59,99 €", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blue),),
                Column(
                  spacing: 30,
                  children: [
                    Container(
                      color: Colors.black12,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical:10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              spacing: 10,
                              children: [
                                Row(
                                  spacing: 5,
                                  children: [
                                    Icon(
                                      Icons.local_shipping_outlined,
                                      color: Colors.blue,
                                      size: 35,
                                    ),
                                    Text("Envío gratis en 24-48 horas"),
                                  ],
                                ),
                                Row(
                                  spacing: 5,
                                  children: [
                                    Icon(
                                      Icons.shield_outlined,
                                      color: Colors.blue,
                                      size: 35,
                                    ),
                                    Text("Devolución fácil 30 dias"),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    BtnCarrito(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Descripcion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Zapatillas cómodas y ligeras para el día a día",
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ],
    );
  }
}

class NombreValoracion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Zapatillas deportivas",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            Text(
              "4.5",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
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
        minimumSize: Size(450, 75),
        iconSize: 26,
        textStyle: TextStyle(fontSize: 20),
      ),
      label: Text("Añadir al carrito"),
      icon: Icon(Icons.shopping_cart),
    );
  }
}
