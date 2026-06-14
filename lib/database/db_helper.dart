import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../model/book.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDB();

    return _database!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'book.db');

    return await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE books(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          author TEXT,
          genre TEXT,
          synopsis TEXT,
          image TEXT,
          publisher TEXT,
          language TEXT,
          status TEXT,
          year INTEGER,
          pages INTEGER,
          rating REAL
        )
        ''');
      },
    );
  }

  Future<int> insertBook(Book book) async {
    final db = await database;

    return await db.insert('books', book.toMap());
  }

  Future<List<Book>> getBooks() async {
    final db = await database;

    final List<Map<String, dynamic>> maps = await db.query('books');

    return List.generate(maps.length, (i) {
      return Book.fromMap(maps[i]);
    });
  }

  Future<int> updateBook(Book book) async {
    final db = await database;

    return await db.update(
      'books',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  Future<int> deleteBook(int id) async {
    final db = await database;

    return await db.delete('books', where: 'id = ?', whereArgs: [id]);
  }
}
