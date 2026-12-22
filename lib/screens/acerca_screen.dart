import 'package:flutter/material.dart';

class AcercaScreen extends StatelessWidget {
  const AcercaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Acerca de")),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "Facturación de una tienda\n\n"
          "Programador: Dario Almachi\n"
          "Carrera: Desarrollo de Software",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
