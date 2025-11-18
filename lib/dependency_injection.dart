import 'package:get_it/get_it.dart';
import 'package:student_database_app/data/repositories/siswa_repository_impl.dart';
import 'package:student_database_app/data/sources/siswa_db.dart';
import 'package:student_database_app/domain/repositories/siswa_repository.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/add_siswa_usecase.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/get_all_siswa_usecase.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/remove_siswa_usecase.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/update_siswa_usecase.dart';

final sl = GetIt.instance;

void setup() {
  // Databases singleton
  sl.registerLazySingleton<SiswaDb>(() => SiswaDb.instance);

  // Repositories singleton
  sl.registerLazySingleton<SiswaRepository>(() => SiswaRepositoryImpl(sl()));

  // Usecases singleton
  sl.registerLazySingleton<GetAllSiswaUsecase>(() => GetAllSiswaUsecase(sl()));
  sl.registerLazySingleton<AddSiswaUsecase>(() => AddSiswaUsecase(sl()));
  sl.registerLazySingleton<UpdateSiswaUsecase>(() => UpdateSiswaUsecase(sl()));
  sl.registerLazySingleton<RemoveSiswaUsecase>(() => RemoveSiswaUsecase(sl()));
}
