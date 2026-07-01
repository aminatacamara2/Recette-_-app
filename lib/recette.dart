class Recette {
  final int? id;        // ← ajouté pour SQLite
  final String nom;
  final String image;
  final String description;
  final String ingredients;
  final double prix;

  Recette({
    this.id,            // ← optionnel car SQLite le génère automatiquement
    required this.nom,
    required this.image,
    required this.description,
    required this.ingredients,
    required this.prix,
  });

  // Convertir Recette → Map (pour sauvegarder dans SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id':           id,
      'nom':          nom,
      'image':        image,
      'description':  description,
      'ingredients':  ingredients,
      'prix':         prix,
    };
  }

  // Convertir Map → Recette (pour lire depuis SQLite)
  factory Recette.fromMap(Map<String, dynamic> map) {
    return Recette(
      id:           map['id'],
      nom:          map['nom'],
      image:        map['image'],
      description:  map['description'],
      ingredients:  map['ingredients'],
      prix:         map['prix'],
    );
  }
}