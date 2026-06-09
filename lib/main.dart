import 'package:flutter/material.dart';
import 'card_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tarjetas Personalizadas',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> productos = [
    {
      "titulo": "Hamburguesa",
      "descripcion": "Deliciosa hamburguesa con queso",
      "imagen":
          "https://www.recetasnestle.com.ec/sites/default/files/srh_recipes/4e4293857c03d819e4ae51de1e86d66a.jpg"
    },
    {
      "titulo": "Pizza",
      "descripcion": "Pizza con pepperoni",
      "imagen":
          "https://papajohns.vtexassets.com/arquivos/ids/158044/FUNDIDA-CON-PEPPERONI.jpg.jpg?v=639008598884170000"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tarjetas Personalizadas"),
        centerTitle: true,
      ),
      body: ListView(
        children: productos.map((producto) {
          return CustomCard(
            titulo: producto["titulo"]!,
            descripcion: producto["descripcion"]!,
            imagen: producto["imagen"]!,
          );
        }).toList(),
      ),
    );
  }
}