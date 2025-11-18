import 'package:student_database_app/data/sources/siswa_db.dart';
import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/repositories/siswa_repository.dart';

class SiswaRepositoryImpl implements SiswaRepository {
  final SiswaDb _siswaDb;
  SiswaRepositoryImpl(this._siswaDb);

  @override
  Future<void> addSiswa(SiswaEntity siswa) async {
    await _siswaDb.addSiswa(siswa);
  }

  @override
  Future<List<SiswaEntity>> getAllSiswa() async {
    final response = await _siswaDb.getAllSiswa();
    return response;
  }

  @override
  Future<void> removeSiswa(int nis) async {
    await _siswaDb.removeSiswa(nis);
  }

  @override
  Future<void> updateSiswa(SiswaEntity siswa) async {
    await _siswaDb.updateSiswa(siswa);
  }
}
