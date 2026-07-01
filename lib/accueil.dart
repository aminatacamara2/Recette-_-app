import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'recette.dart';
import 'detail_recette.dart';
import 'ajout_recette.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  List<Recette> recettes = [];

  @override
  void initState() {
    super.initState();
    chargerRecettes();
  }

  Future<void> chargerRecettes() async {
    recettes = await DatabaseHelper.instance.lireRecettes();
    setState(() {});
  }

  Future<void> supprimer(int id) async {
    await DatabaseHelper.instance.supprimerRecette(id);
    chargerRecettes();
  }

  Future<void> ouvrirAjout() async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AjoutRecette(),
      ),
    );

    if (resultat == true) {
      chargerRecettes();
    }
  }

  Future<void> ouvrirModification(Recette recette) async {
    final resultat = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AjoutRecette(recette: recette),
      ),
    );

    if (resultat == true) {
      chargerRecettes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Recettes"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: ouvrirAjout,
          )
        ],
      ),

      body: recettes.isEmpty
          ? const Center(
        child: Text(
          "Aucune recette enregistrée",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: recettes.length,
        itemBuilder: (context, index) {
          final recette = recettes[index];

          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 5,
            child: Column(
              children: [

                ListTile(
                  leading: Image.asset(
                    recette.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),

                  title: Text(recette.nom),

                  subtitle: Text("${recette.prix} FCFA"),
                ),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [

                    TextButton(
                      child: const Text("Détails"),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailRecette(recette: recette),
                          ),
                        );
                      },
                    ),

                    TextButton(
                      child: const Text("Modifier"),
                      onPressed: () {
                        ouvrirModification(recette);
                      },
                    ),

                    TextButton(
                      child: const Text(
                        "Supprimer",
                        style: TextStyle(
                            color: Colors.red),
                      ),
                      onPressed: () {
                        supprimer(recette.id!);
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}