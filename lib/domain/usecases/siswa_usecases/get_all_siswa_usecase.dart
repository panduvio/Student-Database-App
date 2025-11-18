import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/repositories/siswa_repository.dart';

class GetAllSiswaUsecase {
  final SiswaRepository repository;

  GetAllSiswaUsecase(this.repository);

  Future<List<SiswaEntity>> getAllSiswa() {
    final siswaLIst = repository.getAllSiswa();
    return siswaLIst;
  }
}
