import 'package:flutter/material.dart';

class Actividad3 extends StatelessWidget {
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
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.phone, color: Colors.white),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.favorite_border, color: Colors.white),
              ),
            ),
          ],
          backgroundColor: Colors.deepOrange,
        ),
        body: Center(
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image(image: NetworkImage('https://picsum.photos/600/400')),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "La Terraza",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Valoracion(),
                          Localizacion(),
                          VerticalDivider(
                            width: 1,
                            thickness: 2,
                            color: Colors.grey,
                          ),
                          Text("20 - 30 € por persona"),
                        ],
                      ),
                    ),
                    Text(
                      "Cocina tradicional con productos de la sierra y una amplia terraza exterior",
                      style: TextStyle(fontWeight: FontWeight.w200),
                    ),
                    Container(
                      color: Color.fromARGB(255, 234, 234, 234),
                      child: Padding(
                        //el pading va fuerea del IntrinsicHeight para que los separadores verticales no toque los bordes del container
                        padding: const EdgeInsets.all(8.0),
                        child: IntrinsicHeight(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  TextButton(
                                    onPressed: () {},
                                    child: Column(
                                      children: [
                                        Icon(
                                          Icons.phone,
                                          color: Colors.deepOrange,
                                          size: 40,
                                        ),
                                        Text("Llamar", style: TextStyle(color: Colors.black),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              VerticalDivider(
                                width: 1,
                                thickness: 2,
                                color: Colors.grey,
                              ),
                              Column(
                                children: [
                                  TextButton(
                                    onPressed: () {},
                                    child: Column(
                                      children: [
                                        Icon(
                                          Icons.phone,
                                          color: Colors.deepOrange,
                                          size: 40,
                                        ),
                                        Text("Llamar", style: TextStyle(color: Colors.black),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              VerticalDivider(
                                width: 1,
                                thickness: 2,
                                color: Colors.grey,
                              ),
                              Column(
                                children: [
                                  TextButton(
                                    onPressed: () {},
                                    child: Column(
                                      children: [
                                        Icon(
                                          Icons.phone,
                                          color: Colors.deepOrange,
                                          size: 40,
                                        ),
                                        Text("Llamar", style: TextStyle(color: Colors.black),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Localizacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.location_pin, color: Colors.deepOrange),
        Text("Aracena", style: TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class Valoracion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Icon(Icons.star, color: Colors.amber),
        Text("4.7", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
