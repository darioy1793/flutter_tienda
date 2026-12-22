import 'package:ejercicio6_tienda/logica/catalogo.dart';

// detalle de la factura
class Linea {
  final Producto producto;
  final int cantidad;
  final double total;

  const Linea(this.producto, this.cantidad, this.total);
}

class Factura {
  final List<Linea> lineas;
  final double subtotal;
  final int porcentajeDescuento;
  final double descuento;
  final double iva;
  final double total;
  final int totalArticulos;
  final String productoMayorVenta;

  const Factura(
    this.lineas,
    this.subtotal,
    this.porcentajeDescuento,
    this.descuento,
    this.iva,
    this.total,
    this.totalArticulos,
    this.productoMayorVenta,
  );
}

double redondear(double valor) {
  
  return (valor * 100 + 0.00001).round() / 100;
}

int obtenerPorcentaje(double subtotal) {
  if (subtotal < 100) {
    return 0;
  } else if (subtotal < 300) {
    return 5;
  } else {
    return 10;
  }
}

// cantidades[i] es la cantidad del producto catalogo[i]
Factura generarFactura(List<int> cantidades) {
  List<Linea> lineas = [];
  double subtotal = 0;
  int totalArticulos = 0;

  for (int i = 0; i < catalogo.length; i++) {
    if (cantidades[i] > 0) {
      double totalLinea = redondear(catalogo[i].precio * cantidades[i]);
      lineas.add(Linea(catalogo[i], cantidades[i], totalLinea));
      subtotal = redondear(subtotal + totalLinea);
      totalArticulos = totalArticulos + cantidades[i];
    }
  }
  ordenarPorTotal(lineas);

  int porcentaje = obtenerPorcentaje(subtotal);
  double descuento = redondear(subtotal * porcentaje / 100);
  double base = subtotal - descuento;
  double iva = redondear(base * 15 / 100);
  double total = redondear(base + iva);

  
  return Factura(
    lineas,
    subtotal,
    porcentaje,
    descuento,
    iva,
    total,
    totalArticulos,
    lineas[0].producto.nombre,
  );
}

// Método burbuja: de mayor a menor total
void ordenarPorTotal(List<Linea> lineas) {
  for (int i = 0; i < lineas.length - 1; i++) {
    for (int j = 0; j < lineas.length - 1 - i; j++) {
      if (lineas[j].total < lineas[j + 1].total) {
        Linea temporal = lineas[j];
        lineas[j] = lineas[j + 1];
        lineas[j + 1] = temporal;
      }
    }
  }
}
