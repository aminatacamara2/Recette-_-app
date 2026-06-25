import 'package:flutter/material.dart';
import 'recette.dart';

class DetailRecette extends StatelessWidget {
  final Recette recette;

  const DetailRecette({
    super.key,
    required this.recette,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recette.nom),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                recette.image,
                height: 250,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              recette.nom,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "Description :",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(recette.description),
            const SizedBox(height: 15),
            const Text(
              "Ingrédients :",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(recette.ingredients),
            const SizedBox(height: 15),
            Text(
              "Prix : ${recette.prix} FCFA",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart),
                label: const Text("Commander"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}