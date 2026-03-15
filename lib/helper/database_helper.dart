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

    // ៣. បង្កើត Table សម្រាប់ Jobs
    await db.execute('''
      CREATE TABLE jobs (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT, 
        jobTitle TEXT NOT NULL,
        companyName TEXT,
        logoUrl TEXT,
        location TEXT,
        salaryMin REAL,
        salaryMax REAL,
        salaryPeriod TEXT,
        timeType TEXT,
        workMode TEXT,
        category TEXT,
        isSaved INTEGER DEFAULT 0,
        vacancy INTEGER,
        website TEXT,
        jobLevel TEXT,
        experience TEXT,
        education TEXT,
        postedAt TEXT,
        jobDescription TEXT,
        minimumQualifications TEXT,
        perksAndBenefits TEXT,
        requiredSkills TEXT,
        aboutCompany TEXT,
        workingHours TEXT,
        workingDays TEXT,
        specificSchedule TEXT,
        contacts TEXT,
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
      SELECT u.id, u.email, u.auth_type, p.* FROM users u
      INNER JOIN profiles p ON u.id = p.user_id
      WHERE u.id = ?
      ''', // ប្រើ p.* ដើម្បីយកគ្រប់ Column ទាំងអស់ពី Table profiles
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

  // ==========================================
  // --- CRUD សម្រាប់ Jobs ---
  // ==========================================

  // ១. បង្កើតការងារថ្មី (Create)
  Future<int> insertJob(Map<String, dynamic> jobData, String employerId) async {
    final db = await instance.database;
    // បញ្ចូល employerId ទៅក្នុង data ដើម្បីដឹងថាការងារនេះរបស់អ្នកណា
    jobData['user_id'] = employerId;
    return await db.insert('jobs', jobData);
  }

  // ២. ទាញយកការងារទាំងអស់ (Read All)
  Future<List<Map<String, dynamic>>> getAllJobs() async {
    final db = await instance.database;
    // តម្រៀបតាម id ធំមុន (ការងារថ្មីៗនៅខាងលើគេ)
    return await db.query('jobs', orderBy: 'id DESC');
  }

  // ៣. ទាញយកការងារតែមួយរបស់អ្នកប្រើប្រាស់ (Read by Employer)
  Future<List<Map<String, dynamic>>> getJobsByEmployer(
    String employerId,
  ) async {
    final db = await instance.database;
    return await db.query(
      'jobs',
      where: 'user_id = ?',
      whereArgs: [employerId],
      orderBy: 'id DESC',
    );
  }

  // ៤. កែប្រែការងារ (Update)
  Future<int> updateJob(int jobId, Map<String, dynamic> jobData) async {
    final db = await instance.database;
    return await db.update(
      'jobs',
      jobData,
      where: 'id = ?',
      whereArgs: [jobId],
    );
  }

  // ៥. លុបការងារ (Delete)
  Future<int> deleteJob(int jobId) async {
    final db = await instance.database;
    return await db.delete('jobs', where: 'id = ?', whereArgs: [jobId]);
  }
}
