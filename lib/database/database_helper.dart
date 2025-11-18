import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'bookmark_products.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE bookmarks(
            id INTEGER PRIMARY KEY,
            title TEXT,
            price REAL,
            category TEXT,
            image TEXT
          )
        ''');
      },
    );
  }

  Future<int> addBookmark(Map<String, dynamic> item) async {
    final client = await db;
    return await client.insert(
      "bookmarks",
      item,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> deleteBookmark(int id) async {
    final client = await db;
    return await client.delete(
      "bookmarks",
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<List<Map<String, dynamic>>> getBookmarks() async {
    final client = await db;
    return await client.query("bookmarks");
  }
}
