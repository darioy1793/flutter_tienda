import 'package:flutter/material.dart';
import 'package:ejercicio6_tienda/screens/my_drawer.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tienda")),
      drawer: const MyDrawer(),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.store, size: 100, color: Colors.deepOrange),
              SizedBox(height: 15),
              
            ],
          ),
        ),
      ),
    );
  }
}
