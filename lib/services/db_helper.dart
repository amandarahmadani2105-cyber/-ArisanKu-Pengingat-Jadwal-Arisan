import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/arisan.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._init();
  static Database? _database;
  DbHelper._init();
  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'arisanku_baru.db');
    _database = await openDatabase(path, version: 1, onCreate: _createDB);
    return _database!;
  }
  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE arisan (id INTEGER PRIMARY KEY AUTOINCREMENT, nama TEXT NOT NULL, owner TEXT NOT NULL, nominal INTEGER NOT NULL, tanggalBayar INTEGER NOT NULL, caraBayar TEXT NOT NULL, isDone INTEGER NOT NULL DEFAULT 0)''');
  }
  Future<int> insertArisan(Arisan a) async {
    final db = await database;
    final map = a.toJson()..remove('id');
    return await db.insert('arisan', map);
  }
  Future<List<Arisan>> getAllArisan() async {
    final db = await database;
    final result = await db.query('arisan', orderBy: 'tanggalBayar ASC');
    return result.map((j) => Arisan.fromJson(j)).toList();
  }
  Future<int> updateArisan(Arisan a) async {
    final db = await database;
    return await db.update('arisan', a.toJson(), where: 'id = ?', whereArgs: [a.id]);
  }
  Future<int> deleteArisan(int id) async {
    final db = await database;
    return await db.delete('arisan', where: 'id = ?', whereArgs: [id]);
  }
}