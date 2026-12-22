import 'package:flutter/material.dart';
import 'package:ejercicio6_tienda/logica/factura.dart';

class FacturaScreen extends StatelessWidget {
  final Factura factura;

  const FacturaScreen(this.factura, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Factura")),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          for (Linea linea in factura.lineas)
            Card(
              child: ListTile(
                title: Text(linea.producto.nombre),
                subtitle: Text("${linea.cantidad} x ${dinero(linea.producto.precio)}"),
                trailing: Text(dinero(linea.total), style: const TextStyle(fontSize: 16)),
              ),
            ),
          const Divider(),
          fila("Subtotal", dinero(factura.subtotal)),
          fila("Descuento (${factura.porcentajeDescuento}%)", "-${dinero(factura.descuento)}"),
          fila("IVA 15%", dinero(factura.iva)),
          fila("TOTAL A PAGAR", dinero(factura.total)),
          const Divider(),
          fila("Producto con mayor venta", factura.productoMayorVenta),
          fila("Total de artículos", "${factura.totalArticulos}"),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Volver al catálogo"),
          ),
        ],
      ),
    );
  }

  String dinero(double valor) {
    return "\$${valor.toStringAsFixed(2)}";
  }

  Widget fila(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(titulo)),
          Text(valor, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
