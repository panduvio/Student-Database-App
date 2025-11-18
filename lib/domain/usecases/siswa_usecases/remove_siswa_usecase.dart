import 'package:student_database_app/domain/repositories/siswa_repository.dart';

class RemoveSiswaUsecase {
  final SiswaRepository repository;

  RemoveSiswaUsecase(this.repository);

  Future<void> removeSiswa(int nis) {
    return repository.removeSiswa(nis);
  }
}
