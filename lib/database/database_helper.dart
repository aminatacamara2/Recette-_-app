import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../recette.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'recettes.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE recettes(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nom TEXT,
          image TEXT,
          description TEXT,
          ingredients TEXT,
          prix REAL
        )
        ''');
      },
    );
  }

  Future<void> ajouterRecette(Recette recette) async {
    final db = await database;
    await db.insert("recettes", recette.toMap());
  }

  Future<List<Recette>> lireRecettes() async {
    final db = await database;

    final List<Map<String, dynamic>> maps =
    await db.query("recettes");

    return List.generate(
      maps.length,
          (i) => Recette.fromMap(maps[i]),
    );
  }

  Future<void> supprimerRecette(int id) async {
    final db = await database;

    await db.delete(
      "recettes",
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future<void> modifierRecette(Recette recette) async {
    final db = await database;

    await db.update(
      "recettes",
      recette.toMap(),
      where: "id=?",
      whereArgs: [recette.id],
    );
  }
}