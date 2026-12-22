import 'package:flutter/material.dart';
import 'package:ejercicio6_tienda/screens/inicio_screen.dart';

/*Implementa una aplicación que genere una factura a partir de un catálogo de productos.
Navegación:
• Drawer con las secciones “Catálogo” y “Acerca de”
• Pantalla Catálogo → botón “Generar factura” → Navigator.push a la pantalla Factura
Requisitos:
• Catálogo definido como una lista constante de objetos Producto (código, nombre, precio,
stock) con al menos 8 productos
• Un TextFormField de cantidad por producto, con una lista de TextEditingController creada
en el constructor
• Validar que la cantidad sea un entero no negativo y no supere el stock; exigir al menos un
producto con cantidad mayor que 0
• Descuento escalonado sobre el subtotal: 0% (menos de $100), 5% ($100 a $299.99), 10%
($300 o más)
• Fórmula:
Total = (Subtotal − Descuento) × (1 +
15
100
)
• Factura: detalle (producto, cantidad, precio unitario, total por línea) ordenado por total de
línea, subtotal, descuento, IVA 15% y total a pagar
• Mostrar el producto con mayor venta y la cantidad total de artículos*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Facturación de una tienda",
      theme: ThemeData(colorSchemeSeed: Colors.deepOrange),
      home: const InicioScreen(),
    );
  }
}
