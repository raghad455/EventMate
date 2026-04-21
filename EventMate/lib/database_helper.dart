import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import 'EventModel.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // تهيئة قاعدة البيانات وإنشاء الجداول
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'app.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // إنشاء الجداول
  Future<void> _onCreate(Database db, int version) async {
    // جدول المستخدمين
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL ,
        role TEXT DEFAULT 'User
      )
    ''');

    // جدول الفعاليات

    await db.execute('''
  CREATE TABLE IF NOT EXISTS events(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    organizer TEXT NOT NULL,
    location TEXT NOT NULL,
    time TEXT NOT NULL,
    date TEXT NOT NULL,
    description TEXT
  )
''');


    // جدول المشاركين في الفعاليات
    await db.execute('''
      CREATE TABLE IF NOT EXISTS event_participants(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        grade TEXT,
        program TEXT,
        major TEXT,
        birthdate TEXT,
        phone TEXT,
        email TEXT,
        FOREIGN KEY(event_id) REFERENCES events(id)
      )
    ''');
  }

  // ====================== CRUD المستخدمين ======================

  Future<int> insertUser(String name , String email , String password , [String role = "User"]) async {
    final db = await database;
    try{
    return await db.insert('users', {
      "name":name,
      "email":email,
      "password":password,
      "role": role
    },
    conflictAlgorithm: ConflictAlgorithm.fail);
  }catch(e){
      return-1;
    }
    }
  Future<bool> checkUserExists(String username) async {
    final db = await database;
    var res = await db.query(
      'users',
      where: 'name = ?',
      whereArgs: [username],
    );
    return res.isNotEmpty; // إذا في نتيجة → المستخدم موجود
  }



  Future<Map<String, dynamic>?> getUser(String username, String password) async {
    final db = await database;
    final res = await db.query(
      'users',
      where: 'name = ? AND password = ?',
      whereArgs: [username.trim(), password.trim()],
    );
    if (res.isNotEmpty) return res.first;
    return null;
  }

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await database;
    return db.query('users');
  }

  Future<int> updateUser(int id, Map<String, dynamic> user) async {
    final db = await database;
    return db.update('users', user, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteUser(int id) async {
    final db = await database;
    return db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  // ====================== CRUD الفعاليات ======================


  // CRUD EVENTS
  Future<int> insertEvent(EventModel event) async {
    final db = await database;
    return db.insert('events', event.toMap());
  }

  // Future<List<EventModel>> getAllEvents() async {
  //   final db = await database;
  //   final rows = await db.query('events');
  //   return rows.map((row) => EventModel.fromMap(row)).toList();
  // }
  Future<List<EventModel>> getAllEvents() async {
    final db = await database;
    final rows = await db.query('events');
    print("📦 عدد الفعاليات داخل قاعدة البيانات: ${rows.length}");
    return rows.map((row) => EventModel.fromMap(row)).toList();
  }

  Future<int> updateEvent(EventModel event) async {
    final db = await database;
    return db.update(
      'events',
      event.toMap(),
      where: 'id = ?',
      whereArgs: [event.id],
    );
  }

  Future<int> deleteEvent(int id) async {
    final db = await database;
    return db.delete('events', where: 'id = ?', whereArgs: [id]);
  }


  // ====================== CRUD المشاركين ======================

  Future<int> insertParticipant(Map<String, dynamic> participant) async {
    final db = await database;
    return db.insert('event_participants', participant);
  }

  Future<List<Map<String, dynamic>>> getParticipantsByEvent(int eventId) async {
    final db = await database;
    return db.query('event_participants', where: 'event_id = ?', whereArgs: [eventId]);
  }

  Future<int> updateParticipant(int id, Map<String, dynamic> participant) async {
    final db = await database;
    return db.update('event_participants', participant, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteParticipant(int id) async {
    final db = await database;
    return db.delete('event_participants', where: 'id = ?', whereArgs: [id]);
  }
}
