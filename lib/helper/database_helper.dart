import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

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
    // 🌟 បន្ថែមការត្រួតពិនិត្យ Platform នៅទីនេះ
    if (kIsWeb) {
      // សម្រាប់ Web
      databaseFactory = databaseFactoryFfiWeb;
    } else if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      // សម្រាប់ Desktop
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 4, // ប្តូរ Version ទៅ ៤ ដោយសារយើងមានការកែប្រែ Table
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
        company_name TEXT,
        about_company TEXT,
        website TEXT,
        telegram TEXT,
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
        user_id TEXT, -- 🌟 ស្ពានភ្ជាប់ទៅថៅកែ (Company)
        
        jobTitle TEXT NOT NULL,
        location TEXT,
        salaryMin REAL,
        salaryMax REAL,
        salaryPeriod TEXT,
        timeType TEXT,
        workMode TEXT,
        category TEXT,
        isSaved INTEGER DEFAULT 0,
        vacancy INTEGER,
        jobLevel TEXT,
        experience TEXT,
        education TEXT,
        postedAt TEXT,
        jobDescription TEXT,
        minimumQualifications TEXT,
        perksAndBenefits TEXT,
        requiredSkills TEXT,
        workingHours TEXT,
        workingDays TEXT,
        specificSchedule TEXT,
        
        -- ចំណាំ: Contacts អាចទុកនៅទីនេះបាន ព្រោះការងារមួយអាចមាន HR ទទួលបន្ទុកខុសៗគ្នា
        contacts TEXT, 
        
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE applications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        job_id INTEGER,
        seeker_id TEXT, -- ID របស់អ្នកដាក់ពាក្យ
        employer_id TEXT, -- ID របស់ថៅកែ (ដើម្បីឱ្យថៅកែងាយស្រួលទាញមើល)
        status TEXT, -- ឧ. 'Pending', 'Reviewed', 'Rejected'
        applied_at TEXT,
        cv_path TEXT, -- ទីតាំង File CV ដែលគាត់បានផ្ញើ
        
        FOREIGN KEY (job_id) REFERENCES jobs (id) ON DELETE CASCADE,
        FOREIGN KEY (seeker_id) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (employer_id) REFERENCES users (id) ON DELETE CASCADE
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

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await instance.database;
    final res = await db.query('users', where: 'email = ?', whereArgs: [email]);
    return res.isNotEmpty ? res.first : null;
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

    // ចម្លង Map ដើម្បីកុំឱ្យប៉ះពាល់ទិន្នន័យដើម
    final Map<String, dynamic> mapToInsert = Map<String, dynamic>.from(jobData);

    // លុប Field ដែលជាន់គ្នាចេញ
    mapToInsert.remove('companyName');
    mapToInsert.remove('logoUrl');
    mapToInsert.remove('website');
    mapToInsert.remove('aboutCompany');

    // 🌟 ចំណុចសំខាន់បំផុតគឺនៅទីនេះ!
    // ត្រូវតែលុប 'id' ចេញ ដើម្បីឱ្យ SQLite បង្កើតលេខរៀងថ្មីដោយស្វ័យប្រវត្តិ
    mapToInsert.remove('id');

    mapToInsert['user_id'] = employerId;
    return await db.insert('jobs', mapToInsert);
  }

  // ២. ទាញយកការងារទាំងអស់ (Read All)
  Future<List<Map<String, dynamic>>> getAllJobs() async {
    final db = await instance.database;
    // 🌟 ទាញទិន្នន័យការងារ បូកបញ្ចូលជាមួយទិន្នន័យក្រុមហ៊ុនដោយស្វ័យប្រវត្តិ
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT 
        j.*, 
        p.company_name AS companyName, 
        p.photo_url AS logoUrl,
        p.about_company AS aboutCompany,
        p.website AS website
      FROM jobs j
      INNER JOIN profiles p ON j.user_id = p.user_id
      ORDER BY j.id DESC
    ''');
    return maps;
  }

  // ៣. ទាញយកការងារតែមួយរបស់អ្នកប្រើប្រាស់ (Read by Employer)
  Future<List<Map<String, dynamic>>> getJobsByEmployer(
    String employerId,
  ) async {
    final db = await instance.database;
    // 🌟 ប្តូរមកប្រើ INNER JOIN ដើម្បីឱ្យ JobModel ទទួលបាន companyName, logoUrl... ដូចគ្នា
    final List<Map<String, dynamic>> maps = await db.rawQuery(
      '''
      SELECT 
        j.*, 
        p.company_name AS companyName, 
        p.photo_url AS logoUrl,
        p.about_company AS aboutCompany,
        p.website AS website
      FROM jobs j
      INNER JOIN profiles p ON j.user_id = p.user_id
      WHERE j.user_id = ?
      ORDER BY j.id DESC
    ''',
      [employerId],
    );

    return maps;
  }

  // ៤. កែប្រែការងារ (Update)
  Future<int> updateJob(int jobId, Map<String, dynamic> jobData) async {
    final db = await instance.database;

    final Map<String, dynamic> mapToUpdate = Map<String, dynamic>.from(jobData);

    // 🌟 លុប Field ដែលមិនមានក្នុង Table 'jobs' ចេញមុននឹង Update
    mapToUpdate.remove('companyName');
    mapToUpdate.remove('logoUrl');
    mapToUpdate.remove('website');
    mapToUpdate.remove('aboutCompany');
    mapToUpdate.remove('id'); // កុំឱ្យវា Update ID ជាន់គ្នា

    return await db.update(
      'jobs',
      mapToUpdate,
      where: 'id = ?',
      whereArgs: [jobId],
    );
  }

  // ៥. លុបការងារ (Delete)
  Future<int> deleteJob(int jobId) async {
    final db = await instance.database;
    return await db.delete('jobs', where: 'id = ?', whereArgs: [jobId]);
  }

  // ==========================================
  // --- CRUD សម្រាប់ Applications ---
  // ==========================================

  Future<int> insertApplication(Map<String, dynamic> appData) async {
    final db = await instance.database;
    return await db.insert('applications', appData);
  }

  Future<List<Map<String, dynamic>>> getApplicationsForEmployer(
    String employerId,
  ) async {
    final db = await instance.database;
    // ប្រើ INNER JOIN ដើម្បីទាញយក Profile អ្នកសុំ និងព័ត៌មានការងារមកជាមួយគ្នា
    return await db.rawQuery(
      '''
      SELECT 
        a.*, 
        p.first_name, p.last_name, p.photo_url, p.email, p.phone,
        j.jobTitle 
      FROM applications a
      INNER JOIN profiles p ON a.seeker_id = p.user_id
      INNER JOIN jobs j ON a.job_id = j.id
      WHERE a.employer_id = ?
      ORDER BY a.id DESC
    ''',
      [employerId],
    );
  }

  Future<int> updateApplicationStatus(
    int applicationId,
    String newStatus,
  ) async {
    final db = await instance.database;
    return await db.update(
      'applications',
      {'status': newStatus},
      where: 'id = ?',
      whereArgs: [applicationId],
    );
  }
}
