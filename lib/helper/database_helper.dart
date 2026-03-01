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
      version: 2, // ប្តូរ Version ទៅ ២ ដោយសារយើងមានការកែប្រែ Table
      onCreate: _createDB,
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON'),
    );
  }

  Future _createDB(Database db, int version) async {
    // ១. Table users ទុកដូចដើម
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT UNIQUE NOT NULL,
        password TEXT,
        auth_type TEXT NOT NULL 
      )
    ''');

    // ២. Update Table profiles ឱ្យត្រូវតាម UserProfileModel ថ្មី
    await db.execute('''
      CREATE TABLE profiles (
        user_id TEXT PRIMARY KEY,
        first_name TEXT NOT NULL,
        last_name TEXT NOT NULL,
        dob TEXT,
        gender TEXT,
        marital_status TEXT,
        nationality TEXT,
        email TEXT,
        phone TEXT,
        position TEXT,
        photo_url TEXT,
        city_province TEXT,
        district_khan TEXT,
        commune_sangkat TEXT,
        village TEXT,
        street TEXT,
        house_no TEXT,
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

  // --- JOIN ទាញទិន្នន័យ (Update ឱ្យត្រូវតាម Fields ថ្មី) ---

  Future<Map<String, dynamic>?> getFullUserData(String userId) async {
    final db = await instance.database;
    final res = await db.rawQuery(
      '''
      SELECT u.id, u.email, u.phone, u.position, u.auth_type, 
             p.first_name, p.last_name, p.dob, p.gender, p.marital_status,
             p.nationality, p.city_province, p.district_khan, p.photo_url
      FROM users u
      INNER JOIN profiles p ON u.id = p.user_id
      WHERE u.id = ?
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
