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
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          title: Text(
            "Presupuesto de viaje",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: const BudgetScreen(),
      ),
    );
  }
}

class BudgetScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final TextEditingController destinoController = TextEditingController();

  String alojamiento = 'Hotel';
  String transporte = 'Coche';
  double dias = 3;
  bool desayuno = false;
  bool seguro = false;
  double total = 0;
  double progreso = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: destinoController,
              decoration: const InputDecoration(labelText: 'Destino'),
            ),
            DropdownButton<String>(
              value: alojamiento,

              items: const [
                DropdownMenuItem(value: 'Hotel', child: Text('Hotel')),
                DropdownMenuItem(
                  value: 'Apartamento',
                  child: Text('Apartamento'),
                ),
                DropdownMenuItem(value: 'Camping', child: Text('Camping')),
              ],
              onChanged: (valor) {
                setState(() {
                  alojamiento = valor!;
                });
              },
            ),
            Text('Días: ${dias.round()}'),
            Slider(
              value: dias,
              min: 1,
              max: 14,
              divisions: 13,
              label: dias.round().toString(),
              onChanged: (valor) {
                setState(() {
                  dias = valor;
                });
              },
            ),
            //radio grup selecctor de transporte
            Text("Transporte"),
            RadioGroup<String>(
              groupValue: transporte,
              onChanged: (valor) {
                setState(() {
                  transporte = valor!;
                });
              },
              child: Column(
                children: [
                  Row(
                    children: const [
                      Radio<String>(value: 'Coche'),
                      Text('Coche'),
                    ],
                  ),
                  Row(
                    children: const [
                      Radio<String>(value: 'Tren'),
                      Text('Tren'),
                    ],
                  ),
                  Row(
                    children: const [
                      Radio<String>(value: 'Avión'),
                      Text('Avión'),
                    ],
                  ),
                  //checkbox de desayuno
                  Row(
                    children: [
                      Checkbox(
                        value: desayuno,
                        onChanged: (valor) {
                          setState(() {
                            desayuno = valor!;
                          });
                        },
                      ),
                      const Text('Añadir desayuno'),
                    ],
                  ),

                  //switch de seguro de viaje
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Seguro de viaje'),
                      Switch(
                        value: seguro,
                        onChanged: (valor) {
                          setState(() {
                            seguro = valor;
                          });
                        },
                      ),
                    ],
                  ),

                  ElevatedButton(
                    onPressed: () {
                      double precioAlojamiento = 0;
                      double precioTransporte = 0;

                      if (alojamiento == 'Hotel') {
                        precioAlojamiento = 90;
                      } else if (alojamiento == 'Apartamento') {
                        precioAlojamiento = 65;
                      } else {
                        precioAlojamiento = 35;
                      }

                      if (transporte == 'Coche') {
                        precioTransporte = 80;
                      } else if (transporte == 'Tren') {
                        precioTransporte = 120;
                      } else {
                        precioTransporte = 220;
                      }

                      double nuevoTotal =
                          precioAlojamiento * dias + precioTransporte;

                      if (desayuno) {
                        nuevoTotal += 10 * dias;
                      }

                      if (seguro) {
                        nuevoTotal += 40;
                      }

                      setState(() {
                        total = nuevoTotal;
                        progreso = total / 1500;
                        if (progreso > 1) {
                          progreso = 1;
                        }
                      });
                    },
                    child: Text("Calcular presupuesto"),
                  ),
                  Text('Presupuesto: ${total.toStringAsFixed(2)} €'),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: progreso),
                  const SizedBox(height: 8),
                  Text(
                    'Porcentaje del presupuesto máximo: '
                    '${(progreso * 100).round()} % [maximo: 1500€]',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
