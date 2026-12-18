import 'package:flutter/material.dart';

import 'package:simulacro_261210/pedidos_page.dart';

class AccesoPage extends StatefulWidget {
  const AccesoPage({super.key});

  @override
  State<AccesoPage> createState() => _AccesoPageState();
}

class _AccesoPageState extends State<AccesoPage> {
  // Clave que identifica el Form; permite llamar a validate().
  final formKey = GlobalKey<FormState>();
  // Controller: permite LEER el texto del campo (pinController.text).
  final pinController = TextEditingController();
  // Controla el Switch "Mostrar PIN".
  bool pinVisible = false;
  // Texto que aparece en rojo si el PIN es incorrecto.
  String mensajeError = '';

  void comprobarPin() {
    // Limpiamos el error anterior. setState redibuja la pantalla.
    setState(() {
      mensajeError = '';
    });
    // PASO 1: validar el FORMATO.
    // validate() ejecuta el validator de todos los campos del Form
    // y devuelve true si todos devuelven null (sin errores).
    if (formKey.currentState!.validate()) {
      // PASO 2: comprobar el VALOR (el PIN correcto es 1234).
      if (pinController.text == '1234') {
        // PIN correcto -> abrimos PedidosPage encima de la pila de pantallas.
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PedidosPage()),
        );
      } else {
        // PIN con formato correcto pero distinto de 1234 -> mostramos error.
        setState(() {
          mensajeError = 'PIN incorrecto';
        });
      }
    }
  }

  // dispose(): Flutter lo llama al destruir la pantalla.
  // Aquí se liberan los controllers para evitar fugas de memoria.
  @override
  void dispose() {
    pinController.dispose();
    super.dispose(); // siempre al final
  }

  // ------------------- INTERFAZ -------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        leading: const Icon(Icons.shopping_cart), // icono a la izquierda
        title: const Text('Pedido de material'),
        backgroundColor: Colors.blue.shade800, // color de la barra
        foregroundColor: Colors.white, // color de textos e iconos de la barra
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          // Form agrupa los campos que se validan a la vez.
          child: Form(
            key: formKey, // conecta el Form con formKey
            // Column: widgets en vertical.
            child: Column(
              children: [
                // Icono del pin
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(Icons.pin, size: 50, color: Colors.blue.shade800),
                ),
                // SizedBox como separador vertical.
                const SizedBox(height: 24),
                const Text(
                  "Introduce tu PIN",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                // ----- Campo del PIN -----
                SizedBox(
                  width: 200, // limita el ancho del campo
                  // TextFormField = TextField + validator (para usar en un Form).
                  child: TextFormField(
                    controller: pinController, // para leer el texto
                    keyboardType: TextInputType.number, // teclado numérico
                    // obscureText true = oculta el texto (puntos).
                    // El Switch controla pinVisible
                    obscureText: !pinVisible,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, letterSpacing: 12),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                      // Oculta el contador "0/4" que aparece con maxLength.
                      counterText: '',
                      errorStyle: TextStyle(letterSpacing: 0),
                    ),
                    // validator: devuelve un String (mensaje de error)
                    // o null si el valor es válido.
                    validator: (valor) {
                      // Comprobamos si esta vacio
                      if (valor == null || valor.isEmpty) {
                        return "Introduce un PIN";
                      } 
                      // ¿No tiene 4 caracteres o no son números?
                      // int.tryParse devuelve null si no se puede convertir.
                      if (valor.length != 4 || int.tryParse(valor) == null) {
                        return "Introduzca 4 digitos";
                      }
                      // null = todo correcto.
                      return null;
                    },
                  ),
                ),
                
                // ----- Switch "Mostrar PIN" -----
                // Row = widgets en horizontal.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Mostrar PIN"),
                    const SizedBox(width: 12),
                    // Switch: value lee la variable, onChanged la modifica.
                    // Patrón de todos los controles: value + onChanged con setState.
                    Switch(
                      value: pinVisible,
                      activeThumbColor: Colors.blue.shade800,
                      onChanged: (valor) {
                        setState(() {
                          pinVisible = valor; // Switch: valor directo (no es null)
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Mensaje de error (vacío al inicio, 'PIN incorrecto' si falla).
                Text(mensajeError, style: TextStyle(color: Colors.red)),
                const SizedBox(height: 12),

                // ----- Botón -----
                SizedBox(
                  width: 180,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    // Se pasa la función SIN paréntesis 
                    // (no se ejecuta ahora, se ejecutará al pulsar).
                    onPressed: comprobarPin,
                    child: Text("Acceder"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
