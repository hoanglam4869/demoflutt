import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/hike.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('hikes.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE hikes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        location TEXT,
        date TEXT,
        parking TEXT,
        lengthKm REAL,
        difficulty TEXT,
        description TEXT
      )
    ''');
  }

  Future<int> insertHike(Hike hike) async {
    final db = await instance.database;
    return await db.insert('hikes', hike.toMap());
  }

  Future<int> updateHike(Hike hike) async {
    final db = await instance.database;
    return await db.update('hikes', hike.toMap(), where: 'id=?', whereArgs: [hike.id]);
  }

  Future<int> deleteHike(int id) async {
    final db = await instance.database;
    return await db.delete('hikes', where: 'id=?', whereArgs: [id]);
  }

  Future<int> deleteAllHikes() async {
    final db = await instance.database;
    return await db.delete('hikes');
  }

  Future<List<Hike>> getAllHikes() async {
    final db = await instance.database;
    final result = await db.query('hikes', orderBy: 'date DESC');
    return result.map((map) => Hike.fromMap(map)).toList();
  }
}
