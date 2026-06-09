import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final String imagen;

  const CustomCard({
    Key? key,
    required this.titulo,
    required this.descripcion,
    required this.imagen,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(12),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              imagen,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              titulo,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              descripcion,
              style: TextStyle(fontSize: 16),
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}