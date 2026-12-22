import 'package:flutter/material.dart';
import 'package:ejercicio6_tienda/logica/catalogo.dart';
import 'package:ejercicio6_tienda/logica/factura.dart';
import 'package:ejercicio6_tienda/screens/factura_screen.dart';

class CatalogoScreen extends StatelessWidget {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final List<TextEditingController> cantidades = [];

  // En el constructor se crea un controlador por cada producto
  CatalogoScreen({super.key}) {
    for (int i = 0; i < catalogo.length; i++) {
      cantidades.add(TextEditingController(text: "0"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Catálogo")),
   
      body: SingleChildScrollView(
        
        padding: const EdgeInsets.fromLTRB(15, 15, 15, 80),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              for (int i = 0; i < catalogo.length; i++) tarjeta(i),
              const SizedBox(height: 15),
              FilledButton(
                onPressed: () => facturar(context),
                child: const Text("Generar factura"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tarjeta(int i) {
    Producto producto = catalogo[i];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(producto.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text("Código: ${producto.codigo}"),
                  Text("\$${producto.precio.toStringAsFixed(2)}  ·  Stock: ${producto.stock}"),
                ],
              ),
            ),
            SizedBox(
              width: 130,
              child: TextFormField(
                controller: cantidades[i],
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Cantidad",
                  border: OutlineInputBorder(),
                  errorMaxLines: 2,
                ),
                validator: (texto) => validarCantidad(texto!, producto.stock),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? validarCantidad(String texto, int stock) {
    int? cantidad = int.tryParse(texto);
    if (cantidad == null) {
      return "Ingrese un entero";
    }
    if (cantidad < 0) {
      return "No puede ser negativo";
    }
    if (cantidad > stock) {
      return "Supera el stock ($stock)";
    }
    return null;
  }

  void mostrarError(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  void facturar(BuildContext context) {
    if (!formKey.currentState!.validate()) {
      mostrarError(context, "Revise las cantidades marcadas en rojo");
      return;
    }

    List<int> valores = [];
    int suma = 0;
    for (TextEditingController controlador in cantidades) {
      int cantidad = int.parse(controlador.text);
      valores.add(cantidad);
      suma = suma + cantidad;
    }

    if (suma == 0) {
      mostrarError(context, "Elija al menos un producto");
      return;
    }

    Factura factura = generarFactura(valores);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FacturaScreen(factura)),
    );
  }
}
