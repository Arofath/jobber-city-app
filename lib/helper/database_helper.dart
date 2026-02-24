import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._init();
  static Database? _database;

  DbHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('jobber_city.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
      // បើកសមត្ថភាព Foreign Key (សំខាន់ណាស់សម្រាប់ Relational DB)
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON'),
    );
  }

  Future _createDB(Database db, int version) async {
    // ១. Table សម្រាប់រក្សាទុកព័ត៌មាន Auth (Login)
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT UNIQUE NOT NULL,
        password TEXT,
        auth_type TEXT NOT NULL -- 'google' ឬ 'local'
      )
    ''');

    // ២. Table សម្រាប់រក្សាទុកព័ត៌មាន Profile (អាច Edit បាន)
    await db.execute('''
      CREATE TABLE profiles (
        user_id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        nickname TEXT,
        gender TEXT,
        dob TEXT,
        photo_url TEXT,
        phone_number TEXT,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');
  }

  // --- CRUD សម្រាប់ Users (Auth) ---

  Future<void> insertUser(Map<String, dynamic> userData) async {
    final db = await instance.database;
    await db.insert(
      'users',
      userData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // --- CRUD សម្រាប់ Profiles ---

  Future<void> insertProfile(Map<String, dynamic> profileData) async {
    final db = await instance.database;
    await db.insert(
      'profiles',
      profileData,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateProfile(Map<String, dynamic> profileData) async {
    final db = await instance.database;
    await db.update(
      'profiles',
      profileData,
      where: 'user_id = ?',
      whereArgs: [profileData['user_id']],
    );
  }

  // --- ទាញទិន្នន័យដោយប្រើ JOIN (ដើម្បីបានទាំង Auth និង Profile ក្នុងពេលតែមួយ) ---

  Future<Map<String, dynamic>?> getFullUserData(String userId) async {
    final db = await instance.database;
    final res = await db.rawQuery(
      '''
      SELECT users.id, users.email, users.auth_type, 
             profiles.name, profiles.gender, profiles.dob, profiles.photo_url
      FROM users
      INNER JOIN profiles ON users.id = profiles.user_id
      WHERE users.id = ?
    ''',
      [userId],
    );

    return res.isNotEmpty ? res.first : null;
  }

  // សម្រាប់ឆែក Login Local
  Future<Map<String, dynamic>?> loginLocal(
    String email,
    String password,
  ) async {
    final db = await instance.database;
    final res = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return res.isNotEmpty ? res.first : null;
  }
}
