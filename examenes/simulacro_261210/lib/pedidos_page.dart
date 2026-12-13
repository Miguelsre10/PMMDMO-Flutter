import 'package:flutter/material.dart';

import 'productos_repository.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  final repositorio = ProductosRepository();
  String busqueda = "";

  @override
  Widget build(BuildContext context) {
    final productos = repositorio.obtenerProductos();
    //resultados de la busqueda. para construir la lista de productos
    final productosFiltrados = productos
        .where(
          (producto) =>
              producto.nombre.toLowerCase().contains(busqueda.toLowerCase()),
        )
        .toList();
    final totalSeleccionados = productos
        .where((producto) => producto.seleccionado)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.shopping_cart),
        title: const Text('Pedido de material'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (option) {
              setState(() {
                if (option == 'seleccionar') {
                  repositorio.seleccionarTodos();
                } else if (option == 'limpiar') {
                  repositorio.limpiarSeleccion();
                }
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'seleccionar',
                child: Text("Seleccionar todos"),
              ),
              PopupMenuItem(value: 'limpiar', child: Text("Limpiar seleccion")),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            //buscador
            TextField(
              decoration: InputDecoration(
                labelText: 'Buscar material',
                prefixIcon: Icon(Icons.search, color: Colors.blue.shade800),
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),
            //lista de productos
            //lista de productos
            //lista de productos
            //lista de productos
            //lista de productos
            Expanded(
              child: ListView.builder(
                itemCount: productosFiltrados.length,
                itemBuilder: (context, index) {
                  final producto = productosFiltrados[index];
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.blue.shade50,
                        child: Icon(Icons.devices, color: Colors.blue),
                      ),
                      title: Text(producto.nombre),
                      subtitle: Text(producto.categoria),
                      trailing: Checkbox(
                        value: producto.seleccionado,
                        onChanged: (valor) {
                          setState(() {
                            repositorio.cambiarSeleccion(producto, valor!);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            // contador de productos seleccionados
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Productos seleccionados",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '$totalSeleccionados',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // boton de solicitud
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  //solicitamos los seleccionados
                },
                icon: const Icon(Icons.shopping_cart_checkout),
                label: const Text(
                  'Solicitar material',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
