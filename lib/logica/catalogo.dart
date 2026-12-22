class Producto {
  final String codigo;
  final String nombre;
  final double precio;
  final int stock;

  const Producto(this.codigo, this.nombre, this.precio, this.stock);
}

const List<Producto> catalogo = [
  Producto("P001", "Teclado", 18.50, 20),
  Producto("P002", "Mouse", 9.99, 35),
  Producto("P003", "Monitor", 145.00, 8),
  Producto("P004", "Audífonos", 24.75, 15),
  Producto("P005", "Cámara web", 32.00, 10),
  Producto("P006", "Memoria USB", 7.25, 50),
  Producto("P007", "Disco externo", 68.90, 12),
  Producto("P008", "Parlantes", 27.40, 9),
];
