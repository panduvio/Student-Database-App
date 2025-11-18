import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/repositories/siswa_repository.dart';

class UpdateSiswaUsecase {
  final SiswaRepository repository;

  UpdateSiswaUsecase(this.repository);

  Future<void> updateSiswa(SiswaEntity siswa) {
    return repository.updateSiswa(siswa);
  }
}
