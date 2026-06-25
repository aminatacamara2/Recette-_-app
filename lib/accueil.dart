import 'package:flutter/material.dart';
import 'recette.dart';
import 'detail_recette.dart';

final List<Recette> recettes = [
  Recette(
    nom: "Pizza",
    image: "assets/Pizza.jpg",
    description: "Délicieuse pizza au fromage.",
    ingredients: "Pâte, fromage, tomate, olives",
    prix: 5000,
  ),
  Recette(
    nom: "Burger",
    image: "assets/Beurguer.jpg",
    description: "Burger savoureux avec viande et légumes.",
    ingredients: "Pain, viande, salade, tomate",
    prix: 3500,
  ),
  Recette(
    nom: "Tacos",
    image: "assets/Tacos.jpg",
    description: "Tacos mexicain très apprécié.",
    ingredients: "Galette, viande, fromage, sauce",
    prix: 4000,
  ),
  Recette(
    nom: "Norvégien",
    image: "assets/Novergien.jpg",
    description: "Recette spéciale norvégienne.",
    ingredients: "Saumon, pommes de terre, crème",
    prix: 6000,
  ),
];

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Recettes"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: recettes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 5,
            child: Column(
              children: [
                ListTile(
                  leading: Image.asset(
                    recettes[index].image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(recettes[index].nom),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailRecette(recette: recettes[index]),
                          ),
                        );
                      },
                      child: const Text("Détails"),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Commander"),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Modifier"),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Supprimer",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}