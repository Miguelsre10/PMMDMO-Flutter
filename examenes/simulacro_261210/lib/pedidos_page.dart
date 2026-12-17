import 'package:flutter/material.dart';

import 'productos_repository.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  // Se crea UNA vez y vive mientras viva la pantalla.
  // Si estuviera dentro de build(), se recrearía en cada setState
  // y se perderían las selecciones
  final repositorio = ProductosRepository();
  // Texto del buscador. También debe conservarse entre reconstrucciones.
  String busqueda = "";

  // Recibe el total de seleccionados y decide qué diálogo mostrar.
  void solicitarMaterial(int totalSeleccionados) {
    // Con 0 seleccionados -> aviso; con alguno -> confirmación.
    if (totalSeleccionados == 0) {
      // CASO 1: sin selección -> diálogo de AVISO (un solo botón).
      // showDialog abre el diálogo; builder devuelve el AlertDialog.
      showDialog(
        //context: [context] --> es el context de la clase State (propiedad heredada),
        context: context,
        // builder: función que CONSTRUYE el contenido del diálogo
        // Flutter la ejecuta al abrirlo y le pasa su propio context el que esta entre parentesis (context).
        builder: (context) {
          return AlertDialog(
            title: const Text('Aviso'),
            content: const Text('Debes seleccionar al menos un producto.'),
            actions: [
              TextButton(
                onPressed: () {
                  // Navigator.pop cierra el diálogo.
                  Navigator.pop(context);
                },
                child: const Text('Aceptar'),
              ),
            ],
          );
        },
      );
    } else {
      // CASO 2: con selección -> diálogo de CONFIRMACIÓN (dos botones).
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Confirmar solicitud'),
            // $variable dentro de un String inserta su valor.
            content: Text(
              '¿Deseas solicitar los $totalSeleccionados productos seleccionados?',
            ),
            actions: [
              // Cancelar
              // solo cierra. La selección se CONSERVA.
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Cancelar'),
              ),
              // Confirmar
              // limpia la selección y cierra.
              TextButton(
                onPressed: () {
                  // Primero modifica los datos (repositorio) dentro de setState
                  // para que la pantalla de detrás se actualice
                  setState(() {
                    repositorio.limpiarSeleccion();
                  });
                  // y después cierra el diálogo.
                  Navigator.pop(context);
                },
                child: const Text('Confirmar'),
              ),
            ],
          );
        },
      );
    }
  }

  // ------------------- INTERFAZ -------------------
  @override
  Widget build(BuildContext context) {
    // valores que se calculan dentro de build() porque dependen
    // del estado y deben recalcularse en cada reconstrucción.

    // Copia de la lista completa (los 8 productos)
    final productos = repositorio.obtenerProductos();
    //resultados de la busqueda. para construir la lista de productos
    final productosFiltrados = productos
        .where(
          (producto) =>
              producto.nombre.toLowerCase().contains(busqueda.toLowerCase()),
        )
        .toList();

    // CONTADOR: se calcula sobre la lista COMPLETA, no sobre la filtrada.
    // Por eso sigue mostrando los seleccionados aunque no se vean en la búsqueda.
    final totalSeleccionados = productos
        .where((producto) => producto.seleccionado)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),

      // ----- BARRA SUPERIOR con menú general -----
      appBar: AppBar(
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.shopping_cart),
        title: const Text('Pedido de material'),
        // actions = widgets a la DERECHA de la barra.
        actions: [
          // PopupMenuButton = menú de los tres puntos.
          // <String> es el tipo del 'value' que devuelve de cada opción.
          // En el AppBar es un menú GENERAL (afecta a toda la lista).
          PopupMenuButton<String>(
            // onSelected recibe el 'value' de la opción pulsada.
            onSelected: (option) {
              setState(() {
                if (option == 'seleccionar') {
                  repositorio.seleccionarTodos();
                } else if (option == 'limpiar') {
                  repositorio.limpiarSeleccion();
                }
              });
            },
            // itemBuilder construye el menú.
            // se abre al pulsar el boton de los tres puntos
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'seleccionar',
                child: Text("Seleccionar todos"),
              ),
              PopupMenuItem(
                value: 'limpiar', 
                child: Text("Limpiar seleccion")
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        // Column: buscador arriba, lista en medio, contador y botón abajo.
        child: Column(
          children: [
            // ----- BUSCADOR -----
            TextField(
              decoration: InputDecoration(
                labelText: 'Buscar material',
                prefixIcon: Icon(Icons.search, color: Colors.blue.shade800),
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              // onChanged se ejecuta en CADA letra escrita -> búsqueda en directo.
              // Guardamos el texto en 'busqueda' y setState reconstruye la lista filtrada.
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),

            // ----- LISTA -----
            // Expanded: la lista ocupa TODO el espacio libre de la Column.
            // Así solo la lista se desplaza; buscador, contador y botón quedan fijos.
            // Sin Expanded, ListView (altura infinita) dentro de Column da error de tamaño.
            Expanded(
              // ListView.builder: construye los elementos a partir de datos.
              child: ListView.builder(
                // itemCount: cuántos elementos hay (de la lista FILTRADA).
                itemCount: productosFiltrados.length,
                // itemBuilder: se llama una vez por elemento; index = posición.
                itemBuilder: (context, index) {
                  // Objeto que corresponde a esta fila.
                  final producto = productosFiltrados[index];
                  // Card = tarjeta con sombra.
                  return Card(
                    color: Colors.white,
                    // ListTile = fila con 4 huecos:
                    // leading | title / subtitle | trailing
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      // leading
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.blue.shade50,
                        child: Icon(Icons.devices, color: Colors.blue),
                      ),
                      // title
                      title: Text(producto.nombre),
                      // subtitle
                      subtitle: Text(producto.categoria),
                      // trailing
                      // Checkbox a la derecha de la fila.
                      trailing: Checkbox(
                        value: producto.seleccionado,
                        onChanged: (valor) {
                          setState(() {
                            // valor! porque en Checkbox puede ser null.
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
            // ----- CONTADOR -----
            // Container: caja con padding, color y bordes (decoration)
            // permite estilos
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
            
            // ----- BOTÓN SOLICITAR -----
            SizedBox(
              width: double.infinity, // ocupa todo el ancho
              // ----- BOTÓN  -----
              child: ElevatedButton.icon(
                // estilo
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                // onPressed espera una FUNCIÓN. Como solicitarMaterial necesita un argumento,
                // se envuelve en una función anónima () { } que solo se ejecuta al pulsar.
                // (Sin envolver, los paréntesis la ejecutarían al construir la pantalla.)
                onPressed: () {
                  //solicitamos los seleccionados
                  solicitarMaterial(totalSeleccionados);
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
