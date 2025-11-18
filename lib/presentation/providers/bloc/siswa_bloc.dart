import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:student_database_app/dependency_injection.dart';
import 'package:student_database_app/domain/entities/siswa_entity.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/add_siswa_usecase.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/get_all_siswa_usecase.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/remove_siswa_usecase.dart';
import 'package:student_database_app/domain/usecases/siswa_usecases/update_siswa_usecase.dart';

part 'siswa_event.dart';
part 'siswa_state.dart';

class SiswaBloc extends Bloc<SiswaEvent, SiswaState> {
  SiswaBloc() : super(TryToGetState()) {
    on<GetAllSiswa>(_getAllSiswa);
    on<AddSiswa>(_addSiswa);
    on<UpdateSiswa>(_updateSiswa);
    on<RemoveSiswa>(_removeSiswa);
  }

  Future<void> _getAllSiswa(GetAllSiswa event, Emitter<SiswaState> emit) async {
    emit(TryToGetState());
    try {
      final siswaList = await sl<GetAllSiswaUsecase>().getAllSiswa();
      emit(GetSuccessState(siswaList));
    } catch (e) {
      throw Exception('Failed to get siswa from bloc: $e');
    }
  }

  Future<void> _addSiswa(AddSiswa event, Emitter<SiswaState> emit) async {
    emit(TryToPostState());
    try {
      await sl<AddSiswaUsecase>().addSiswa(event.siswa);
      emit(PostSuccessState());
    } catch (e) {
      throw Exception('Failed to add siswa from bloc: $e');
    }
  }

  Future<void> _updateSiswa(UpdateSiswa event, Emitter<SiswaState> emit) async {
    emit(TryToPostState());
    try {
      await sl<UpdateSiswaUsecase>().updateSiswa(event.siswa);
      emit(PostSuccessState());
    } catch (e) {
      throw Exception('Failed to get siswa from bloc: $e');
    }
  }

  Future<void> _removeSiswa(RemoveSiswa event, Emitter<SiswaState> emit) async {
    emit(TryToRemoveState());
    try {
      await sl<RemoveSiswaUsecase>().removeSiswa(event.nis);
      emit(RemoveSuccessState());
    } catch (e) {
      throw Exception('Failed to get siswa from bloc: $e');
    }
  }
}
