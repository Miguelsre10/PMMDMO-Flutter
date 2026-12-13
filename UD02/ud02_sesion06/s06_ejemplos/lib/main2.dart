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
          title: Text(
            "Registro de usuario",
            style: TextStyle(color: Colors.white),
          ),
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
        ),
        body: const RegisterScreen(),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? perfil;
  String resultado = '';
  bool ocultarPassword = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              //nombre
              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Introduce tu nombre';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),

              //correo electronico
              TextFormField(
                controller: correoController,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                ),
                validator: (valor) {
                  if (valor == null || !valor.contains('@')) {
                    return 'Introduce un correo válido';
                  }
                  return null;
                },
              ),
              SizedBox(height: 5),
              //contraseña
              TextFormField(
                controller: passwordController,
                obscureText: ocultarPassword,
                decoration: InputDecoration(
                  labelText: 'Contraseña',
                  suffixIcon: IconButton(
                    icon: Icon(
                      ocultarPassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        ocultarPassword = !ocultarPassword;
                      });
                    },
                  ),
                ),
                validator: (valor) {
                  if (valor == null || valor.length < 6) {
                    return 'Mínimo 6 caracteres';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              //perfil Alumno / Profesor
              DropdownButtonFormField<String>(
                initialValue: perfil,
                decoration: const InputDecoration(labelText: 'Perfil'),
                items: const [
                  DropdownMenuItem(value: 'Alumno', child: Text('Alumno')),
                  DropdownMenuItem(value: 'Profesor', child: Text('Profesor')),
                ],
                onChanged: (valor) {
                  perfil = valor;
                },
                validator: (valor) {
                  if (valor == null) {
                    return 'Selecciona un perfil';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              //boton registro
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    setState(() {
                      resultado =
                          'Usuario: ${nombreController.text} - Perfil: $perfil';
                    });
                  }
                },
                child: const Text('Registrarse'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
