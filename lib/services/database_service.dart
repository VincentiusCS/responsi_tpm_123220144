import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/spell_model.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'harry_potter.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE session (
            id INTEGER PRIMARY KEY,
            username TEXT NOT NULL,
            isLoggedIn INTEGER NOT NULL DEFAULT 0
          )
        ''');
        await db.execute('''
          CREATE TABLE favorite_spells (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            spell TEXT NOT NULL,
            use TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE selected_house (
            id INTEGER PRIMARY KEY,
            house TEXT NOT NULL
          )
        ''');
      },
    );

    return _database!;
  }

  // Session methods

  Future<void> saveSession(String username) async {
    final db = await database;
    await db.delete('session');
    await db.insert('session', {
      'id': 1,
      'username': username,
      'isLoggedIn': 1,
    });
  }

  Future<Map<String, dynamic>?> getSession() async {
    final db = await database;
    final result = await db.query('session', limit: 1);
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  Future<void> clearSession() async {
    final db = await database;
    await db.delete('session');
  }

  // Favorite spells methods

  Future<void> addFavoriteSpell(SpellModel spell) async {
    final db = await database;
    await db.insert('favorite_spells', {
      'spell': spell.spell,
      'use': spell.use,
    });
  }

  Future<void> removeFavoriteSpell(String spellName) async {
    final db = await database;
    await db.delete(
      'favorite_spells',
      where: 'spell = ?',
      whereArgs: [spellName],
    );
  }

  Future<List<SpellModel>> getFavoriteSpells() async {
    final db = await database;
    final result = await db.query('favorite_spells');
    return result
        .map((row) => SpellModel(spell: row['spell'] as String, use: row['use'] as String))
        .toList();
  }

  Future<bool> isSpellFavorited(String spellName) async {
    final db = await database;
    final result = await db.query(
      'favorite_spells',
      where: 'spell = ?',
      whereArgs: [spellName],
    );
    return result.isNotEmpty;
  }

  // House selection methods

  Future<void> saveSelectedHouse(String houseName) async {
    final db = await database;
    await db.delete('selected_house');
    await db.insert('selected_house', {
      'id': 1,
      'house': houseName,
    });
  }

  Future<String?> getSelectedHouse() async {
    final db = await database;
    final result = await db.query('selected_house', limit: 1);
    if (result.isNotEmpty) {
      return result.first['house'] as String;
    }
    return null;
  }
}
