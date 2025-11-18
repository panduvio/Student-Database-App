part of 'siswa_bloc.dart';

abstract class SiswaState {}

class TryToGetState extends SiswaState {}

class TryToPostState extends SiswaState {}

class TryToRemoveState extends SiswaState {}

class PostSuccessState extends SiswaState {}

class RemoveSuccessState extends SiswaState {}

class GetSuccessState extends SiswaState {
  final List<SiswaEntity> siswaList;

  GetSuccessState(this.siswaList);
}
