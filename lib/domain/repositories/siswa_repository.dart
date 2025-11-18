import 'package:student_database_app/domain/entities/siswa_entity.dart';

abstract class SiswaRepository {
  Future<void> addSiswa(SiswaEntity siswa);
  Future<void> updateSiswa(SiswaEntity siswa);
  Future<void> removeSiswa(int nis);
  Future<List<SiswaEntity>> getAllSiswa();
}
