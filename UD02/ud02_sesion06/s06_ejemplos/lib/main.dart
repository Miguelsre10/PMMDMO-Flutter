import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          title: Text("Configuracion", style: TextStyle(color: Colors.white)),
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        ),
        body: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool notificaciones = true;
  bool recibirNovedades = false;
  double tamanoTexto = 18;
  String tema = "claro";

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.notifications_none_outlined,
                  color: Colors.deepPurple,
                  size: 2*tamanoTexto,
                ),
                Text("Notificaciones"),
                Spacer(flex: 1),
                Switch(
                  value: notificaciones,
                  onChanged: (valor) {
                    setState(() {
                      notificaciones = valor;
                    });
                  },
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.mail_outline, color: Colors.deepPurple, size: 2*tamanoTexto),
                Checkbox(
                  value: recibirNovedades,
                  onChanged: (valor) {
                    setState(() {
                      recibirNovedades = valor!;
                    });
                  },
                ),
                Text("Recibir novedades por correo"),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.format_size, color: Colors.deepPurple, size: 2*tamanoTexto),
                Slider(
                  min: 14,
                  max: 30,
                  divisions: 8,
                  label: tamanoTexto.round().toString(),
                  value: tamanoTexto,
                  onChanged: (value) {
                    setState(() {
                      tamanoTexto = value;
                    });
                  },
                ),
                Text(
                  "Tamaño del texto: ${tamanoTexto.round()}px",
                  style: TextStyle(fontSize: tamanoTexto),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.palette_outlined,
                  color: Colors.deepPurple,
                  size: 2*tamanoTexto,
                ),
                Text(
                  "Tema de la aplicacion",
                  style: TextStyle(fontSize: tamanoTexto),
                ),
              ],
            ),
            RadioGroup<String>(
              groupValue: tema,
              onChanged: (valor) {
                setState(() {
                  tema = valor!;
                });
              },
              child: Column(
                children: [
                  Row(
                    children: const [
                      Radio<String>(value: 'claro'),
                      Text("Claro"),
                    ],
                  ),
                  Row(
                    children: const [
                      Radio<String>(value: 'oscuro'),
                      Text("Oscuro"),
                    ],
                  ),
                  Row(
                    children: const [
                      Radio<String>(value: 'sistema'),
                      Text("Sistema"),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              color: const Color.fromARGB(255, 220, 199, 255),
              child: Column(
                children: [
                  Text("Notificaciones: ${notificaciones}"),
                  Text("Novedades: ${recibirNovedades}"),
                  Text("Tamaño del texto: ${tamanoTexto}"),
                  Text("Tema: $tema"),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
