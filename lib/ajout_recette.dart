import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'recette.dart';

class AjoutRecette extends StatefulWidget {
  final Recette? recette;

  const AjoutRecette({super.key, this.recette});

  @override
  State<AjoutRecette> createState() => _AjoutRecetteState();
}

class _AjoutRecetteState extends State<AjoutRecette> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController imageController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController ingredientController = TextEditingController();
  final TextEditingController prixController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.recette != null) {
      nomController.text = widget.recette!.nom;
      imageController.text = widget.recette!.image;
      descriptionController.text = widget.recette!.description;
      ingredientController.text = widget.recette!.ingredients;
      prixController.text = widget.recette!.prix.toString();
    }
  }

  Future<void> enregistrer() async {
    final recette = Recette(
      id: widget.recette?.id,
      nom: nomController.text,
      image: imageController.text,
      description: descriptionController.text,
      ingredients: ingredientController.text,
      prix: double.parse(prixController.text),
    );

    if (widget.recette == null) {
      await DatabaseHelper.instance.ajouterRecette(recette);
    } else {
      await DatabaseHelper.instance.modifierRecette(recette);
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  Widget champ(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.recette == null
              ? "Ajouter une recette"
              : "Modifier une recette",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            champ("Nom", nomController),
            champ("Image (ex: assets/Pizza.jpg)", imageController),
            champ("Description", descriptionController),
            champ("Ingrédients", ingredientController),
            champ("Prix", prixController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: enregistrer,
              child: Text(
                widget.recette == null
                    ? "Ajouter"
                    : "Modifier",
              ),
            ),
          ],
        ),
      ),
    );
  }
}