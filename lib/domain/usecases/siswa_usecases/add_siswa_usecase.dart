import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/repositories/siswa_repository.dart';

class AddSiswaUsecase {
  final SiswaRepository repository;

  AddSiswaUsecase(this.repository);

  Future<void> addSiswa(SiswaEntity siswa) {
    return repository.addSiswa(siswa);
  }
}
