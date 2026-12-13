import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: InicioPage(), debugShowCheckedModeBanner: false),
  );
}

class Libro {
  final String titulo;
  final String autor;
  final String genero;

  Libro({required this.titulo, required this.autor, required this.genero});
}

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  final List<Libro> libros = [
    Libro(titulo: 'Dune', autor: 'Frank Herbert', genero: 'Ciencia ficción'),
    Libro(titulo: 'El Hobbit', autor: 'J. R. R. Tolkien', genero: 'Fantasía'),
    Libro(
      titulo: 'Fundación',
      autor: 'Isaac Asimov',
      genero: 'Ciencia ficción',
    ),
    Libro(
      titulo: 'Cien años de soledad',
      autor: 'Gabriel García Márquez',
      genero: 'Realismo mágico',
    ),
    Libro(titulo: '1984', autor: 'George Orwell', genero: 'Distopía'),
    Libro(
      titulo: 'El nombre del viento',
      autor: 'Patrick Rothfuss',
      genero: 'Fantasía',
    ),
    Libro(
      titulo: 'Don Quijote de la Mancha',
      autor: 'Miguel de Cervantes',
      genero: 'Clásico',
    ),
    Libro(titulo: 'It', autor: 'Stephen King', genero: 'Terror'),
    Libro(
      titulo: 'Asesinato en el Orient Express',
      autor: 'Agatha Christie',
      genero: 'Misterio',
    ),
    Libro(
      titulo: 'La sombra del viento',
      autor: 'Carlos Ruiz Zafón',
      genero: 'Misterio',
    ),
    Libro(
      titulo: 'Orgullo y prejuicio',
      autor: 'Jane Austen',
      genero: 'Romance',
    ),
    Libro(
      titulo: 'Sapiens: De animales a dioses',
      autor: 'Yuval Noah Harari',
      genero: 'Ensayo',
    ),
    Libro(
      titulo: 'El problema de los tres cuerpos',
      autor: 'Cixin Liu',
      genero: 'Ciencia ficción',
    ),
    // Nuevos libros añadidos:
    Libro(
      titulo: 'Crónica de una muerte anunciada',
      autor: 'Gabriel García Márquez',
      genero: 'Novela',
    ),
    Libro(titulo: 'Un mundo feliz', autor: 'Aldous Huxley', genero: 'Distopía'),
    Libro(
      titulo: 'El camino de los reyes',
      autor: 'Brandon Sanderson',
      genero: 'Fantasía',
    ),
    Libro(
      titulo: 'Los pilares de la Tierra',
      autor: 'Ken Follett',
      genero: 'Novela histórica',
    ),
    Libro(titulo: 'Drácula', autor: 'Bram Stoker', genero: 'Terror'),
    Libro(
      titulo: 'Fahrenheit 451',
      autor: 'Ray Bradbury',
      genero: 'Ciencia ficción',
    ),
    Libro(
      titulo: 'El silencio de los corderos',
      autor: 'Thomas Harris',
      genero: 'Thriller',
    ),
    Libro(
      titulo: 'Crimen y castigo',
      autor: 'Fiódor Dostoyevski',
      genero: 'Clásico',
    ),
    Libro(titulo: 'Rayuela', autor: 'Julio Cortázar', genero: 'Novela'),
    Libro(
      titulo: 'La casa de los espíritus',
      autor: 'Isabel Allende',
      genero: 'Realismo mágico',
    ),
    Libro(
      titulo: 'Neuromante',
      autor: 'William Gibson',
      genero: 'Ciencia ficción',
    ),
    Libro(titulo: 'El código Da Vinci', autor: 'Dan Brown', genero: 'Thriller'),
    Libro(
      titulo: 'Harry Potter y la piedra filosofal',
      autor: 'J. K. Rowling',
      genero: 'Fantasía',
    ),
    Libro(titulo: 'El resplandor', autor: 'Stephen King', genero: 'Terror'),
    Libro(
      titulo: 'Patria',
      autor: 'Fernando Aramburu',
      genero: 'Novela contemporánea',
    ),
  ];

  String mensaje = 'Selecciona un libro';

  void mostrarFicha(Libro libro) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(libro.titulo),
          content: Text('Autor: ${libro.autor}\nGénero: ${libro.genero}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biblioteca')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(mensaje),
            Expanded(
              child: ListView.builder(
                itemCount: libros.length,
                itemBuilder: (context, index) {
                  final libro = libros[index];
                  return Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.book),
                          title: Text(libro.titulo),
                          subtitle: Text(libro.autor),
                          // ---------------------  acciones
                          onTap: () {
                            setState(() {
                              mensaje = 'Seleccionado: ${libro.titulo}';
                            });
                          },
                          onLongPress: () {
                            mostrarFicha(libro);
                          },
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.only(left: 12, bottom: 8),
                          child: Chip(label: Text(libro.genero)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
