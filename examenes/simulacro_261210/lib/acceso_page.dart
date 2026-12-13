import 'package:flutter/material.dart';

import 'package:simulacro_261210/pedidos_page.dart';

class AccesoPage extends StatefulWidget {
  const AccesoPage({super.key});

  @override
  State<AccesoPage> createState() => _AccesoPageState();
}

class _AccesoPageState extends State<AccesoPage> {
  final formKey = GlobalKey<FormState>();
  final pinController = TextEditingController();
  bool pinVisible = false;
  String mensajeError = '';

  void comprobarPin() {
    setState(() {
      mensajeError = '';
    });
    //valida todos los componentes del formulario usando validator
    if (formKey.currentState!.validate()) {
      if (pinController.text == '1234') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PedidosPage()),
        );
      } else {
        setState(() {
          mensajeError = 'PIN incorrecto';
        });
      }
    }
  }

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        leading: const Icon(Icons.shopping_cart),
        title: const Text('Pedido de material'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                //icono del pin
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(Icons.pin, size: 50, color: Colors.blue.shade800),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Introduce tu PIN",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                //cuadro del pin
                SizedBox(
                  width: 200,
                  child: TextFormField(
                    controller: pinController,
                    keyboardType: TextInputType.number,
                    obscureText: !pinVisible,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, letterSpacing: 12),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                      //oculta el contador de caracteres que aparece al poner un maxLenght
                      counterText: '',
                      errorStyle: TextStyle(letterSpacing: 0),
                    ),
                    //validamos el contrnido de el campo del formulairo
                    validator: (valor) {
                      if (valor == null || valor.isEmpty) {
                        return "Introduce un PIN";
                      }
                      if (valor.length != 4 || int.tryParse(valor) == null) {
                        return "Introduzca 4 digitos";
                      }
                      // validator devuelve null si no hay errores
                      return null;
                    },
                  ),
                ),
                // Switch para ocultar el pin
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Mostrar PIN"),
                    const SizedBox(width: 12),
                    Switch(
                      value: pinVisible,
                      activeThumbColor: Colors.blue.shade800,
                      onChanged: (valor) {
                        setState(() {
                          pinVisible = valor;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                //mensaje de error
                Text(mensajeError, style: TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
                //boton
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
