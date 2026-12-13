void main() {
  //Producto p = new Producto("producto", 34, false);
  Producto p2 = new Producto(nombre: "objeto", precio: 2.1);
  Producto p3 = new Producto(nombre: "item", precio: 5.3, disponible: true);
  //p.mostrarDatos();
  p2.mostrarDatos();
  p3.mostrarDatos();
}

class Producto {
  String? nombre;
  double? precio;
  bool? disponible;

  /*Producto(String nombre, double precio, [bool disponible = true]) {
    this.nombre = nombre;
    this.precio = precio;
    this.disponible = disponible;
  }*/

  Producto({required this.nombre, required this.precio, this.disponible = true});


  void mostrarDatos() {
    print("\nProducto: $nombre\nPrecio: $precio\nDisponible: $disponible");
  }
}
