import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:student_database_app/domain/entities/siswa_entity.dart';

class SiswaDb {
  static final SiswaDb instance = SiswaDb._init();
  static Database? _database;
  static final String _tableName = 'siswa.db';

  SiswaDb._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB(_tableName);
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE siswa (
        nis INTEGER PRIMARY KEY,
        nama TEXT,
        alamat TEXT,
        lulus INTEGER
      )
    ''');
  }

  Future<List<SiswaEntity>> getAllSiswa() async {
    try {
      final db = await database;
      final siswaList = await db.query('siswa');
      return siswaList.map((e) => SiswaEntity.fromMap(e)).toList();
    } catch (e) {
      throw Exception('Failed to get all siswa: $e');
    }
  }

  Future<void> addSiswa(SiswaEntity siswa) async {
    try {
      final db = await instance.database;
      db.insert('siswa', siswa.toMap());
    } catch (e) {
      throw Exception('Failed to add siswa: $e');
    }
  }

  Future<void> removeSiswa(int id) async {
    try {
      final db = await database;
      await db.delete('siswa', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('Failed to delete siswa $id: $e');
    }
  }

  Future<void> updateSiswa(SiswaEntity siswa) async {
    try {
      final db = await database;
      await db.update(
        'siswa',
        siswa.toMap(),
        where: 'nis = ?',
        whereArgs: [siswa.nis],
      );
    } catch (e) {
      throw Exception('Failed to update siswa: $e');
    }
  }
}
