import 'package:flutter/material.dart';

import 'acceso_page.dart';

// main() es lo primero que se ejecuta al arrancar la aplicación.
void main() {
  // runApp() recibe el widget RAÍZ de la aplicación.
  runApp(
    const MaterialApp(home: AccesoPage(), debugShowCheckedModeBanner: false),
    // home = PRIMERA pantalla que se muestra al arrancar.
  );
}







