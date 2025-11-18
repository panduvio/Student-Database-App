part of 'siswa_bloc.dart';

abstract class SiswaEvent {}

class AddSiswa extends SiswaEvent {
  final SiswaEntity siswa;

  AddSiswa({required this.siswa});
}

class GetAllSiswa extends SiswaEvent {}

class UpdateSiswa extends SiswaEvent {
  final SiswaEntity siswa;

  UpdateSiswa({required this.siswa});
}

class RemoveSiswa extends SiswaEvent {
  final int nis;

  RemoveSiswa({required this.nis});
}
